.class public Lcom/transsion/TMS/TMSImpl;
.super Ljava/lang/Object;
.source "TMSImpl.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TMSImpl"

.field private static isdebug:Z = true

.field private static mGAMEFuncitonName:Ljava/lang/String;

.field private static mGameObjectName:Ljava/lang/String;

.field private static mManager:Lcom/transsion/tms/sdk/TMSManager;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Init(Landroid/app/Activity;)I
    .locals 2

    :try_start_0
    invoke-static {p0}, Lcom/transsion/tms/sdk/TMSManager;->getTMSManager(Landroid/content/Context;)Lcom/transsion/tms/sdk/TMSManager;

    move-result-object p0

    sput-object p0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz p0, :cond_0

    new-instance p0, Lcom/transsion/TMS/TMSImpl$1;

    invoke-direct {p0}, Lcom/transsion/TMS/TMSImpl$1;-><init>()V

    new-instance v0, Lcom/transsion/TMS/TMSImpl$2;

    invoke-direct {v0}, Lcom/transsion/TMS/TMSImpl$2;-><init>()V

    sget-object v1, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    invoke-virtual {v1, v0, p0}, Lcom/transsion/tms/sdk/TMSManager;->startTMS(Lcom/transsion/tms/sdk/TMSConnectionListener;Lcom/transsion/tms/sdk/aidl/ITMSCallback;)V

    sget-boolean p0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz p0, :cond_0

    const-string p0, "TMSImpl"

    const-string v0, "Init startInit"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static RegisterCallBack(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    sput-object p0, Lcom/transsion/TMS/TMSImpl;->mGameObjectName:Ljava/lang/String;

    sput-object p1, Lcom/transsion/TMS/TMSImpl;->mGAMEFuncitonName:Ljava/lang/String;

    sget-object p0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    const-string p1, "TMSImpl"

    if-eqz p0, :cond_1

    sget-boolean p0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz p0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "registerCallBack ret: mGameObjectName :"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mGameObjectName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " mGAMEFuncitonName :"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mGAMEFuncitonName:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object p0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    new-instance p1, Lcom/transsion/TMS/TMSImpl$3;

    invoke-direct {p1}, Lcom/transsion/TMS/TMSImpl$3;-><init>()V

    invoke-virtual {p0, p1}, Lcom/transsion/tms/sdk/TMSManager;->registerCallBack(Lcom/transsion/tms/sdk/aidl/ITMSCallback;)Z

    move-result p0

    return p0

    :cond_1
    sget-boolean p0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz p0, :cond_2

    const-string p0, "registerCallBack mManager= null "

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic access$000()Z
    .locals 1

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    return v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mGameObjectName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mGAMEFuncitonName:Ljava/lang/String;

    return-object v0
.end method

.method public static appStartCompleted()V
    .locals 2

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    const-string v0, "TMSImpl"

    const-string v1, "appStartCompleted: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/transsion/tms/sdk/TMSManager;->appStartCompleted()V

    :cond_1
    return-void
.end method

.method public static cancelAllRequest()Z
    .locals 3

    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/transsion/tms/sdk/TMSManager;->cancelAllRequest()Z

    move-result v0

    sget-boolean v1, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cancelAllRequest: ret:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TMSImpl"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static cancelRequest(Ljava/lang/String;)Z
    .locals 3

    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/transsion/tms/sdk/TMSManager;->cancelRequest(Ljava/lang/String;)Z

    move-result v0

    sget-boolean v1, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cancelRequest: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " ret :"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "TMSImpl"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static getDeviceTemperature(Ljava/lang/String;)F
    .locals 2

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " ,getDeviceTemperature:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    invoke-virtual {v1, p0}, Lcom/transsion/tms/sdk/TMSManager;->getDeviceTemperature(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMSImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/transsion/tms/sdk/TMSManager;->getDeviceTemperature(Ljava/lang/String;)F

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static getSDKVersion()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getSDKVersion: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    invoke-virtual {v1}, Lcom/transsion/tms/sdk/TMSManager;->getSDKVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMSImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    invoke-virtual {v0}, Lcom/transsion/tms/sdk/TMSManager;->getSDKVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    const-string v0, ""

    return-object v0
.end method

.method public static getServerVersion()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getServerVersion: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    invoke-virtual {v1}, Lcom/transsion/tms/sdk/TMSManager;->getServerVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMSImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    invoke-virtual {v0}, Lcom/transsion/tms/sdk/TMSManager;->getServerVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    const-string v0, ""

    return-object v0
.end method

.method public static isAcceleratedEnabled(Ljava/lang/String;)Z
    .locals 2

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isAcceleratedEnabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    invoke-virtual {v1, p0}, Lcom/transsion/tms/sdk/TMSManager;->isAcceleratedEnabled(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMSImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/transsion/tms/sdk/TMSManager;->isAcceleratedEnabled(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static isAppNetWorkAccelerated()Z
    .locals 2

    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isAppNetWorkAccelerated: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    invoke-virtual {v1}, Lcom/transsion/tms/sdk/TMSManager;->isAppNetWorkAccelerated()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMSImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    invoke-virtual {v0}, Lcom/transsion/tms/sdk/TMSManager;->isAppNetWorkAccelerated()Z

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static isLowRamDevice()Z
    .locals 2

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " ,isLowRamDevice:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    invoke-virtual {v1}, Lcom/transsion/tms/sdk/TMSManager;->isLowRamDevice()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMSImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/transsion/tms/sdk/TMSManager;->isLowRamDevice()Z

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static isSupportAccelerate()Z
    .locals 2

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isSupportAccelerate: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    invoke-virtual {v1}, Lcom/transsion/tms/sdk/TMSManager;->isSupportAccelerate()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMSImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/transsion/tms/sdk/TMSManager;->isSupportAccelerate()Z

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static isSupportFeatureByType(Ljava/lang/String;)Z
    .locals 2

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " ,isSupportFeatureByType:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    invoke-virtual {v1, p0}, Lcom/transsion/tms/sdk/TMSManager;->isSupportFeatureByType(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMSImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/transsion/tms/sdk/TMSManager;->isSupportFeatureByType(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static requestBindCpu(Ljava/lang/String;I)Z
    .locals 3

    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    int-to-long v1, p1

    invoke-virtual {v0, p0, v1, v2}, Lcom/transsion/tms/sdk/TMSManager;->requestBindCpu(Ljava/lang/String;J)Z

    move-result v0

    sget-boolean v1, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "requestBindCpu type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " tid :"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " ret:"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TMSImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static requestBoost(Ljava/lang/String;ILjava/lang/String;)Z
    .locals 3

    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0, p1, p2}, Lcom/transsion/tms/sdk/TMSManager;->requestBoost(Ljava/lang/String;ILjava/lang/String;)Z

    move-result v0

    sget-boolean v1, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "requestBoost type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " time :"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " level :"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " ret :"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TMSImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static requestRefreshMode(I)Z
    .locals 2

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "requestRefreshMode:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMSImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/transsion/tms/sdk/TMSManager;->requestRefreshMode(I)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static requestResource(Ljava/lang/String;IZ)Z
    .locals 2

    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "requestResource: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " time :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " issync: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMSImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    invoke-virtual {v0, p0, p1, p2}, Lcom/transsion/tms/sdk/TMSManager;->requestResource(Ljava/lang/String;IZ)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static requestUnbindCpu(I)Z
    .locals 3

    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    int-to-long v1, p0

    invoke-virtual {v0, v1, v2}, Lcom/transsion/tms/sdk/TMSManager;->requestUnbindCpu(J)Z

    move-result v0

    sget-boolean v1, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "requestUnbindCpu tid: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " ret:"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "TMSImpl"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static restartTMS()V
    .locals 2

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    const-string v0, "TMSImpl"

    const-string v1, " ,restartTMS:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/transsion/tms/sdk/TMSManager;->restartTMS()V

    :cond_1
    return-void
.end method

.method public static setMultilinkEnabledByPhone(Z)Z
    .locals 2

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " ,setMultilinkEnabledByPhone:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    invoke-virtual {v1, p0}, Lcom/transsion/tms/sdk/TMSManager;->setMultilinkEnabledByPhone(Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMSImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/transsion/tms/sdk/TMSManager;->setMultilinkEnabledByPhone(Z)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static startVibrator(Ljava/lang/String;IIII)V
    .locals 8

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    const-string v0, "TMSImpl"

    const-string v1, " ,startVibrator:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v2, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v2, :cond_1

    move-object v3, p0

    move v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    invoke-virtual/range {v2 .. v7}, Lcom/transsion/tms/sdk/TMSManager;->startVibrator(Ljava/lang/String;IIII)V

    :cond_1
    return-void
.end method

.method public static stopTMS()V
    .locals 2

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    const-string v0, "TMSImpl"

    const-string v1, " ,stopTMS:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/transsion/tms/sdk/TMSManager;->stopTMS()V

    :cond_1
    return-void
.end method

.method public static switchAppNetWorkAccelerated(ZLjava/lang/String;)Z
    .locals 2

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "switchAppNetWorkAccelerated: isOpen: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " pkgName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMSImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0, p1}, Lcom/transsion/tms/sdk/TMSManager;->switchAppNetWorkAccelerated(ZLjava/lang/String;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static uploadAppInfo(Ljava/lang/String;)V
    .locals 2

    sget-boolean v0, Lcom/transsion/TMS/TMSImpl;->isdebug:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "uploadAppInfo: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TMSImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/transsion/TMS/TMSImpl;->mManager:Lcom/transsion/tms/sdk/TMSManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/transsion/tms/sdk/TMSManager;->uploadAppInfo(Ljava/lang/String;)V

    :cond_1
    return-void
.end method
