.class public Lcom/moba/unityplugin/GoogleLocationUtil;
.super Ljava/lang/Object;
.source "GoogleLocationUtil.java"


# static fields
.field private static TAG:Ljava/lang/String; = "GoogleLocationUtil"

.field private static UnityFunctionName:Ljava/lang/String; = ""

.field private static UnityGameObjectName:Ljava/lang/String; = ""

.field private static fusedLocationClient:Lcom/google/android/gms/location/FusedLocationProviderClient;

.field private static instance:Lcom/moba/unityplugin/GoogleLocationUtil;

.field private static mLocationRequest:Lcom/google/android/gms/location/LocationRequest;


# instance fields
.field private locationCallback:Lcom/google/android/gms/location/LocationCallback;


# direct methods
.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetUnityFunctionName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->UnityFunctionName:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetUnityGameObjectName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->UnityGameObjectName:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/moba/unityplugin/GoogleLocationUtil$3;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/GoogleLocationUtil$3;-><init>(Lcom/moba/unityplugin/GoogleLocationUtil;)V

    iput-object v0, p0, Lcom/moba/unityplugin/GoogleLocationUtil;->locationCallback:Lcom/google/android/gms/location/LocationCallback;

    return-void
.end method

.method private createLocationRequest(Landroid/app/Activity;)V
    .locals 3

    invoke-static {}, Lcom/google/android/gms/location/LocationRequest;->create()Lcom/google/android/gms/location/LocationRequest;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->mLocationRequest:Lcom/google/android/gms/location/LocationRequest;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/location/LocationRequest;->setInterval(J)Lcom/google/android/gms/location/LocationRequest;

    sget-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->mLocationRequest:Lcom/google/android/gms/location/LocationRequest;

    const-wide/16 v1, 0x1388

    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/location/LocationRequest;->setFastestInterval(J)Lcom/google/android/gms/location/LocationRequest;

    sget-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->mLocationRequest:Lcom/google/android/gms/location/LocationRequest;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/google/android/gms/location/LocationRequest;->setPriority(I)Lcom/google/android/gms/location/LocationRequest;

    new-instance v0, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;

    invoke-direct {v0}, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;-><init>()V

    sget-object v1, Lcom/moba/unityplugin/GoogleLocationUtil;->mLocationRequest:Lcom/google/android/gms/location/LocationRequest;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;->addLocationRequest(Lcom/google/android/gms/location/LocationRequest;)Lcom/google/android/gms/location/LocationSettingsRequest$Builder;

    move-result-object v0

    invoke-static {p1}, Lcom/google/android/gms/location/LocationServices;->getSettingsClient(Landroid/app/Activity;)Lcom/google/android/gms/location/SettingsClient;

    move-result-object p1

    invoke-virtual {v0}, Lcom/google/android/gms/location/LocationSettingsRequest$Builder;->build()Lcom/google/android/gms/location/LocationSettingsRequest;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/google/android/gms/location/SettingsClient;->checkLocationSettings(Lcom/google/android/gms/location/LocationSettingsRequest;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, Lcom/moba/unityplugin/GoogleLocationUtil$1;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/GoogleLocationUtil$1;-><init>(Lcom/moba/unityplugin/GoogleLocationUtil;)V

    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    new-instance v0, Lcom/moba/unityplugin/GoogleLocationUtil$2;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/GoogleLocationUtil$2;-><init>(Lcom/moba/unityplugin/GoogleLocationUtil;)V

    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    return-void
.end method

.method public static getInstance()Lcom/moba/unityplugin/GoogleLocationUtil;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->instance:Lcom/moba/unityplugin/GoogleLocationUtil;

    if-nez v0, :cond_0

    new-instance v0, Lcom/moba/unityplugin/GoogleLocationUtil;

    invoke-direct {v0}, Lcom/moba/unityplugin/GoogleLocationUtil;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->instance:Lcom/moba/unityplugin/GoogleLocationUtil;

    :cond_0
    sget-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->instance:Lcom/moba/unityplugin/GoogleLocationUtil;

    return-object v0
.end method

.method private requestLocationUpdate()V
    .locals 4

    sget-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->fusedLocationClient:Lcom/google/android/gms/location/FusedLocationProviderClient;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/moba/unityplugin/GoogleLocationUtil;->mLocationRequest:Lcom/google/android/gms/location/LocationRequest;

    iget-object v2, p0, Lcom/moba/unityplugin/GoogleLocationUtil;->locationCallback:Lcom/google/android/gms/location/LocationCallback;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/google/android/gms/location/FusedLocationProviderClient;->requestLocationUpdates(Lcom/google/android/gms/location/LocationRequest;Lcom/google/android/gms/location/LocationCallback;Landroid/os/Looper;)Lcom/google/android/gms/tasks/Task;

    :cond_0
    return-void
.end method

.method public static setGoogleLocation(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/GoogleLocationUtil;->UnityGameObjectName:Ljava/lang/String;

    sput-object p1, Lcom/moba/unityplugin/GoogleLocationUtil;->UnityFunctionName:Ljava/lang/String;

    return-void
.end method

.method private startLocationUpdate(Landroid/app/Activity;)V
    .locals 2

    sget-boolean v0, Lcom/moba/unityplugin/LBSManager;->_bGetLastKnownLocation:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->fusedLocationClient:Lcom/google/android/gms/location/FusedLocationProviderClient;

    invoke-virtual {v0}, Lcom/google/android/gms/location/FusedLocationProviderClient;->getLastLocation()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, Lcom/moba/unityplugin/GoogleLocationUtil$5;

    invoke-direct {v1, p0}, Lcom/moba/unityplugin/GoogleLocationUtil$5;-><init>(Lcom/moba/unityplugin/GoogleLocationUtil;)V

    invoke-virtual {v0, p1, v1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Landroid/app/Activity;Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    new-instance v0, Lcom/moba/unityplugin/GoogleLocationUtil$4;

    invoke-direct {v0, p0}, Lcom/moba/unityplugin/GoogleLocationUtil$4;-><init>(Lcom/moba/unityplugin/GoogleLocationUtil;)V

    invoke-virtual {p1, v0}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/moba/unityplugin/GoogleLocationUtil;->requestLocationUpdate()V

    :goto_0
    return-void
.end method


# virtual methods
.method public requestLocation(Landroid/app/Activity;)V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->mLocationRequest:Lcom/google/android/gms/location/LocationRequest;

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/moba/unityplugin/GoogleLocationUtil;->createLocationRequest(Landroid/app/Activity;)V

    :cond_0
    sget-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->fusedLocationClient:Lcom/google/android/gms/location/FusedLocationProviderClient;

    if-nez v0, :cond_1

    invoke-static {p1}, Lcom/google/android/gms/location/LocationServices;->getFusedLocationProviderClient(Landroid/app/Activity;)Lcom/google/android/gms/location/FusedLocationProviderClient;

    move-result-object v0

    sput-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->fusedLocationClient:Lcom/google/android/gms/location/FusedLocationProviderClient;

    :cond_1
    invoke-direct {p0, p1}, Lcom/moba/unityplugin/GoogleLocationUtil;->startLocationUpdate(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-static {}, Lcom/moba/unityplugin/Utile;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "requestLocation,Exception : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/moba/unityplugin/Utile;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public stopUpdate()V
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/GoogleLocationUtil;->fusedLocationClient:Lcom/google/android/gms/location/FusedLocationProviderClient;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/moba/unityplugin/GoogleLocationUtil;->locationCallback:Lcom/google/android/gms/location/LocationCallback;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/location/FusedLocationProviderClient;->removeLocationUpdates(Lcom/google/android/gms/location/LocationCallback;)Lcom/google/android/gms/tasks/Task;

    :cond_0
    return-void
.end method
