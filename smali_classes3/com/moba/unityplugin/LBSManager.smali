.class public Lcom/moba/unityplugin/LBSManager;
.super Ljava/lang/Object;
.source "LBSManager.java"


# static fields
.field private static TAG:Ljava/lang/String; = "LBSManager"

.field private static UnityFunctionName:Ljava/lang/String; = ""

.field private static UnityGameObjectName:Ljava/lang/String; = ""

.field public static _bGetLastKnownLocation:Z = true

.field public static _bGetLocation:Z

.field private static isChannelHuaweiAG:Z

.field private static listProvider:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mActivity:Landroid/app/Activity;

.field private static m_LocationListener:Landroid/location/LocationListener;

.field private static m_LocationManager:Landroid/location/LocationManager;

.field private static provider:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/LBSManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetUnityFunctionName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/LBSManager;->UnityFunctionName:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetUnityGameObjectName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/LBSManager;->UnityGameObjectName:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetisChannelHuaweiAG()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/LBSManager;->isChannelHuaweiAG:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetmActivity()Landroid/app/Activity;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/LBSManager;->mActivity:Landroid/app/Activity;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetm_LocationListener()Landroid/location/LocationListener;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/LBSManager;->m_LocationListener:Landroid/location/LocationListener;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetm_LocationManager()Landroid/location/LocationManager;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/LBSManager;->m_LocationManager:Landroid/location/LocationManager;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetprovider()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/LBSManager;->provider:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputm_LocationListener(Landroid/location/LocationListener;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/LBSManager;->m_LocationListener:Landroid/location/LocationListener;

    return-void
.end method

.method static bridge synthetic -$$Nest$smstartHuaweiLocation()V
    .locals 0

    invoke-static {}, Lcom/moba/unityplugin/LBSManager;->startHuaweiLocation()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static GetLocation(Landroid/app/Activity;Z)V
    .locals 3

    sput-object p0, Lcom/moba/unityplugin/LBSManager;->mActivity:Landroid/app/Activity;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/moba/unityplugin/LBSManager;->_bGetLocation:Z

    sput-boolean p1, Lcom/moba/unityplugin/LBSManager;->_bGetLastKnownLocation:Z

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/moba/unityplugin/LBSManager;->getLocationManager(Landroid/content/Context;)Landroid/location/LocationManager;

    move-result-object p0

    sput-object p0, Lcom/moba/unityplugin/LBSManager;->m_LocationManager:Landroid/location/LocationManager;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/location/LocationManager;->getProviders(Z)Ljava/util/List;

    move-result-object p0

    sput-object p0, Lcom/moba/unityplugin/LBSManager;->listProvider:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-nez p0, :cond_0

    sget-object p0, Lcom/moba/unityplugin/LBSManager;->UnityGameObjectName:Ljava/lang/String;

    sget-object p1, Lcom/moba/unityplugin/LBSManager;->UnityFunctionName:Ljava/lang/String;

    const-string v0, ""

    invoke-static {p0, p1, v0}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object p0, Lcom/moba/unityplugin/LBSManager;->listProvider:Ljava/util/List;

    const-string v0, "network"

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    sput-object v0, Lcom/moba/unityplugin/LBSManager;->provider:Ljava/lang/String;

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/moba/unityplugin/LBSManager;->listProvider:Ljava/util/List;

    const-string v0, "gps"

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    sput-object v0, Lcom/moba/unityplugin/LBSManager;->provider:Ljava/lang/String;

    :goto_0
    sget-object p0, Lcom/moba/unityplugin/LBSManager;->provider:Ljava/lang/String;

    if-eqz p0, :cond_5

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/moba/unityplugin/LBSManager;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GetLocation, provider: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/moba/unityplugin/LBSManager;->provider:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    sget-boolean p0, Lcom/moba/unityplugin/LBSManager;->_bGetLastKnownLocation:Z

    if-eqz p0, :cond_5

    sget-object p0, Lcom/moba/unityplugin/LBSManager;->m_LocationManager:Landroid/location/LocationManager;

    sget-object v0, Lcom/moba/unityplugin/LBSManager;->provider:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object p0

    if-eqz p0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/moba/unityplugin/LBSManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "GetLocation, Location Result : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    sget-boolean v0, Lcom/moba/unityplugin/LBSManager;->_bGetLocation:Z

    if-nez v0, :cond_4

    sget-object v0, Lcom/moba/unityplugin/LBSManager;->UnityGameObjectName:Ljava/lang/String;

    sget-object v1, Lcom/moba/unityplugin/LBSManager;->UnityFunctionName:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-boolean p1, Lcom/moba/unityplugin/LBSManager;->_bGetLocation:Z

    :cond_4
    return-void

    :cond_5
    invoke-static {}, Lcom/moba/unityplugin/LBSManager;->RegiestLocationListenner()V

    return-void

    :cond_6
    sget-object p0, Lcom/moba/unityplugin/LBSManager;->UnityGameObjectName:Ljava/lang/String;

    sget-object p1, Lcom/moba/unityplugin/LBSManager;->UnityFunctionName:Ljava/lang/String;

    const-string v0, "NoProvider"

    invoke-static {p0, p1, v0}, Lcom/moba/unityplugin/UnityBridge;->sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static RegiestLocationListenner()V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/moba/unityplugin/LBSManager$1;

    invoke-direct {v1}, Lcom/moba/unityplugin/LBSManager$1;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static SetChannelHuaweiAG(Z)V
    .locals 0

    sput-boolean p0, Lcom/moba/unityplugin/LBSManager;->isChannelHuaweiAG:Z

    return-void
.end method

.method public static SetLBSManager(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/LBSManager;->UnityGameObjectName:Ljava/lang/String;

    sput-object p1, Lcom/moba/unityplugin/LBSManager;->UnityFunctionName:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/moba/unityplugin/GoogleLocationUtil;->setGoogleLocation(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static getLocationManager(Landroid/content/Context;)Landroid/location/LocationManager;
    .locals 1

    const-string v0, "location"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/location/LocationManager;

    return-object p0
.end method

.method private static startHuaweiLocation()V
    .locals 8

    :try_start_0
    const-string v0, "com.moba.unityplugin.HwLocationHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string/jumbo v1, "startLocationUpdate"

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/app/Activity;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-class v4, Ljava/lang/String;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    sget-object v2, Lcom/moba/unityplugin/LBSManager;->mActivity:Landroid/app/Activity;

    aput-object v2, v1, v5

    sget-object v2, Lcom/moba/unityplugin/LBSManager;->UnityGameObjectName:Ljava/lang/String;

    aput-object v2, v1, v6

    sget-object v2, Lcom/moba/unityplugin/LBSManager;->UnityFunctionName:Ljava/lang/String;

    aput-object v2, v1, v7

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_0

    :catch_3
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_0

    :catch_4
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/moba/unityplugin/LBSManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "com.moba.unityplugin.HwLocationHelper method no found, Exception :  "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_5
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/moba/unityplugin/LBSManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "com.moba.unityplugin.HwLocationHelper class no found, Exception :  "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method
