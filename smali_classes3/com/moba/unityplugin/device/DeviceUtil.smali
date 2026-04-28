.class public Lcom/moba/unityplugin/device/DeviceUtil;
.super Ljava/lang/Object;
.source "DeviceUtil.java"


# static fields
.field public static androidId:Ljava/lang/String;

.field static macSha1:Ljava/lang/String;

.field public static macShortMd5:Ljava/lang/String;

.field private static nonGoogleIdsReadOnce:Z


# instance fields
.field public abi:Ljava/lang/String;

.field apiLevel:Ljava/lang/String;

.field appInstallTime:Ljava/lang/String;

.field appUpdateTime:Ljava/lang/String;

.field appVersion:Ljava/lang/String;

.field public buildName:Ljava/lang/String;

.field clientSdk:Ljava/lang/String;

.field public country:Ljava/lang/String;

.field public deviceManufacturer:Ljava/lang/String;

.field public deviceName:Ljava/lang/String;

.field public deviceType:Ljava/lang/String;

.field public displayHeight:Ljava/lang/String;

.field public displayWidth:Ljava/lang/String;

.field fbAttributionId:Ljava/lang/String;

.field public hardwareName:Ljava/lang/String;

.field isTrackingEnabled:Ljava/lang/Boolean;

.field public language:Ljava/lang/String;

.field public osName:Ljava/lang/String;

.field public osVersion:Ljava/lang/String;

.field packageName:Ljava/lang/String;

.field public playAdId:Ljava/lang/String;

.field playAdIdSource:Ljava/lang/String;

.field public screenDensity:Ljava/lang/String;

.field public screenFormat:Ljava/lang/String;

.field public screenSize:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/device/Util;->getLocale(Landroid/content/res/Configuration;)Ljava/util/Locale;

    move-result-object v2

    iget v0, v0, Landroid/content/res/Configuration;->screenLayout:I

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/device/DeviceUtil;->getPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/moba/unityplugin/device/DeviceUtil;->packageName:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/device/DeviceUtil;->getAppVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/moba/unityplugin/device/DeviceUtil;->appVersion:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/moba/unityplugin/device/DeviceUtil;->getDeviceType(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/moba/unityplugin/device/DeviceUtil;->deviceType:Ljava/lang/String;

    invoke-direct {p0}, Lcom/moba/unityplugin/device/DeviceUtil;->getDeviceName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/moba/unityplugin/device/DeviceUtil;->deviceName:Ljava/lang/String;

    invoke-direct {p0}, Lcom/moba/unityplugin/device/DeviceUtil;->getDeviceManufacturer()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/moba/unityplugin/device/DeviceUtil;->deviceManufacturer:Ljava/lang/String;

    invoke-direct {p0}, Lcom/moba/unityplugin/device/DeviceUtil;->getOsName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/moba/unityplugin/device/DeviceUtil;->osName:Ljava/lang/String;

    invoke-direct {p0}, Lcom/moba/unityplugin/device/DeviceUtil;->getOsVersion()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/moba/unityplugin/device/DeviceUtil;->osVersion:Ljava/lang/String;

    invoke-direct {p0}, Lcom/moba/unityplugin/device/DeviceUtil;->getApiLevel()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/moba/unityplugin/device/DeviceUtil;->apiLevel:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/moba/unityplugin/device/DeviceUtil;->getLanguage(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/moba/unityplugin/device/DeviceUtil;->language:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/moba/unityplugin/device/DeviceUtil;->getCountry(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/moba/unityplugin/device/DeviceUtil;->country:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/moba/unityplugin/device/DeviceUtil;->getScreenSize(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/moba/unityplugin/device/DeviceUtil;->screenSize:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/moba/unityplugin/device/DeviceUtil;->getScreenFormat(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/device/DeviceUtil;->screenFormat:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/device/DeviceUtil;->getScreenDensity(Landroid/util/DisplayMetrics;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/device/DeviceUtil;->screenDensity:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/device/DeviceUtil;->getDisplayWidth(Landroid/util/DisplayMetrics;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/device/DeviceUtil;->displayWidth:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/moba/unityplugin/device/DeviceUtil;->getDisplayHeight(Landroid/util/DisplayMetrics;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/device/DeviceUtil;->displayHeight:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/device/DeviceUtil;->getFacebookAttributionId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/device/DeviceUtil;->fbAttributionId:Ljava/lang/String;

    invoke-direct {p0}, Lcom/moba/unityplugin/device/DeviceUtil;->getHardwareName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/device/DeviceUtil;->hardwareName:Ljava/lang/String;

    invoke-direct {p0}, Lcom/moba/unityplugin/device/DeviceUtil;->getABI()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/device/DeviceUtil;->abi:Ljava/lang/String;

    invoke-direct {p0}, Lcom/moba/unityplugin/device/DeviceUtil;->getBuildName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/device/DeviceUtil;->buildName:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/device/DeviceUtil;->getAppInstallTime(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/moba/unityplugin/device/DeviceUtil;->appInstallTime:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/device/DeviceUtil;->getAppUpdateTime(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/moba/unityplugin/device/DeviceUtil;->appUpdateTime:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private getABI()Ljava/lang/String;
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/device/Util;->getSupportedAbis()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    array-length v1, v0

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0

    :cond_1
    :goto_0
    invoke-static {}, Lcom/moba/unityplugin/device/Util;->getCpuAbi()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getApiLevel()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getAppInstallTime(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x1000

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'Z"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    iget-wide v2, p1, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private getAppUpdateTime(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x1000

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'Z"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    iget-wide v2, p1, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private getAppVersion(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private getBuildName()Ljava/lang/String;
    .locals 1

    sget-object v0, Landroid/os/Build;->ID:Ljava/lang/String;

    return-object v0
.end method

.method private getCountry(Ljava/util/Locale;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getDeviceManufacturer()Ljava/lang/String;
    .locals 1

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    return-object v0
.end method

.method private getDeviceName()Ljava/lang/String;
    .locals 1

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v0
.end method

.method private getDeviceType(I)Ljava/lang/String;
    .locals 1

    and-int/lit8 p1, p1, 0xf

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const-string/jumbo p1, "tablet"

    return-object p1

    :cond_1
    const-string p1, "phone"

    return-object p1
.end method

.method private getDisplayHeight(Landroid/util/DisplayMetrics;)Ljava/lang/String;
    .locals 0

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getDisplayWidth(Landroid/util/DisplayMetrics;)Ljava/lang/String;
    .locals 0

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getFacebookAttributionId(Landroid/content/Context;)Ljava/lang/String;
    .locals 8

    const-string v0, "aid"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string p1, "content://com.facebook.katana.provider.AttributionIdProvider"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-nez p1, :cond_0

    return-object v1

    :cond_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-object v1

    :cond_1
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    return-object v1
.end method

.method private getHardwareName()Ljava/lang/String;
    .locals 1

    sget-object v0, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    return-object v0
.end method

.method private getLanguage(Ljava/util/Locale;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static getMacSha1(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-static {p0}, Lcom/moba/unityplugin/device/Util;->sha1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getMacShortMd5(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, ":"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/moba/unityplugin/device/Util;->md5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getOsName()Ljava/lang/String;
    .locals 1

    const-string v0, "android"

    return-object v0
.end method

.method private getOsVersion()Ljava/lang/String;
    .locals 1

    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    return-object v0
.end method

.method private getPackageName(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getScreenDensity(Landroid/util/DisplayMetrics;)Ljava/lang/String;
    .locals 1

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const/16 v0, 0x8c

    if-ge p1, v0, :cond_1

    const-string p1, "low"

    return-object p1

    :cond_1
    const/16 v0, 0xc8

    if-le p1, v0, :cond_2

    const-string p1, "high"

    return-object p1

    :cond_2
    const-string p1, "medium"

    return-object p1
.end method

.method private getScreenFormat(I)Ljava/lang/String;
    .locals 1

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x10

    if-eq p1, v0, :cond_1

    const/16 v0, 0x20

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const-string p1, "long"

    return-object p1

    :cond_1
    const-string p1, "normal"

    return-object p1
.end method

.method private getScreenSize(I)Ljava/lang/String;
    .locals 1

    and-int/lit8 p1, p1, 0xf

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const-string/jumbo p1, "xlarge"

    return-object p1

    :cond_1
    const-string p1, "large"

    return-object p1

    :cond_2
    const-string p1, "normal"

    return-object p1

    :cond_3
    const-string/jumbo p1, "small"

    return-object p1
.end method

.method public static reloadNonPlayIds(Landroid/content/Context;)V
    .locals 2

    sget-boolean v0, Lcom/moba/unityplugin/device/DeviceUtil;->nonGoogleIdsReadOnce:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "android.permission.ACCESS_WIFI_STATE"

    invoke-static {p0, v0}, Lcom/moba/unityplugin/device/Util;->checkPermission(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "DeviceUtil"

    const-string v1, "Missing permission: ACCESS_WIFI_STATE"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-static {p0}, Lcom/moba/unityplugin/device/Util;->getMacAddress(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/moba/unityplugin/device/DeviceUtil;->getMacSha1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/moba/unityplugin/device/DeviceUtil;->macSha1:Ljava/lang/String;

    invoke-static {v0}, Lcom/moba/unityplugin/device/DeviceUtil;->getMacShortMd5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/device/DeviceUtil;->macShortMd5:Ljava/lang/String;

    invoke-static {p0}, Lcom/moba/unityplugin/device/Util;->getAndroidId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/moba/unityplugin/device/DeviceUtil;->androidId:Ljava/lang/String;

    const/4 p0, 0x1

    sput-boolean p0, Lcom/moba/unityplugin/device/DeviceUtil;->nonGoogleIdsReadOnce:Z

    return-void
.end method


# virtual methods
.method public reloadPlayIds(Landroid/content/Context;)V
    .locals 4

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moba/unityplugin/device/DeviceUtil;->playAdIdSource:Ljava/lang/String;

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_2

    :try_start_0
    invoke-static {p1}, Lcom/moba/unityplugin/device/GooglePlayServicesClient;->getGooglePlayServicesInfo(Landroid/content/Context;)Lcom/moba/unityplugin/device/GooglePlayServicesClient$GooglePlayServicesInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/moba/unityplugin/device/GooglePlayServicesClient$GooglePlayServicesInfo;->getGpsAdid()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/moba/unityplugin/device/DeviceUtil;->playAdId:Ljava/lang/String;

    if-eqz v3, :cond_0

    const-string/jumbo v3, "service"

    iput-object v3, p0, Lcom/moba/unityplugin/device/DeviceUtil;->playAdIdSource:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    :cond_0
    invoke-static {p1}, Lcom/moba/unityplugin/device/Util;->getPlayAdId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/moba/unityplugin/device/DeviceUtil;->playAdId:Ljava/lang/String;

    if-eqz v3, :cond_1

    const-string v1, "library"

    iput-object v1, p0, Lcom/moba/unityplugin/device/DeviceUtil;->playAdIdSource:Ljava/lang/String;

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-ge v0, v2, :cond_5

    :try_start_1
    invoke-static {p1}, Lcom/moba/unityplugin/device/GooglePlayServicesClient;->getGooglePlayServicesInfo(Landroid/content/Context;)Lcom/moba/unityplugin/device/GooglePlayServicesClient$GooglePlayServicesInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moba/unityplugin/device/GooglePlayServicesClient$GooglePlayServicesInfo;->isTrackingEnabled()Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/moba/unityplugin/device/DeviceUtil;->isTrackingEnabled:Ljava/lang/Boolean;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-eqz v1, :cond_3

    goto :goto_2

    :catch_1
    nop

    :cond_3
    invoke-static {p1}, Lcom/moba/unityplugin/device/Util;->isPlayTrackingEnabled(Landroid/content/Context;)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/moba/unityplugin/device/DeviceUtil;->isTrackingEnabled:Ljava/lang/Boolean;

    if-eqz v1, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_5
    :goto_2
    return-void
.end method
