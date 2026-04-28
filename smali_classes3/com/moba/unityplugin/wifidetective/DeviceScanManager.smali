.class public Lcom/moba/unityplugin/wifidetective/DeviceScanManager;
.super Ljava/lang/Object;
.source "DeviceScanManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "DeviceScanManager"

.field private static mContext:Landroid/content/Context;

.field private static mDebug:Z

.field private static mDeviceList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moba/unityplugin/wifidetective/IP_MAC;",
            ">;"
        }
    .end annotation
.end field

.field private static mDeviceScanHandler:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

.field private static mGameObjectName:Ljava/lang/String;

.field private static mHandlerThread:Lcom/moba/unityplugin/wifidetective/CustomHandlerThread;

.field private static mScanCallbackName:Ljava/lang/String;

.field private static mScanResult:Lcom/moba/unityplugin/wifidetective/DeviceScanResult;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDeviceList:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Init(Landroid/content/Context;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->Setup()V

    return-void
.end method

.method public static LogDebug(Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "DeviceScanManager"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static LogDebug(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static LogError(Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "DeviceScanManager"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static LogError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static LogWarn(Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "DeviceScanManager"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static LogWarn(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static SetCallback(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mGameObjectName:Ljava/lang/String;

    sput-object p1, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mScanCallbackName:Ljava/lang/String;

    sget-boolean p0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    if-eqz p0, :cond_0

    const-string p0, "DeviceScanManager"

    const-string p1, "SetCallback"

    invoke-static {p0, p1}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static SetDebug(Z)V
    .locals 0

    sput-boolean p0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    return-void
.end method

.method public static Setup()V
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    if-eqz v0, :cond_0

    const-string v0, "DeviceScanManager"

    const-string v1, "Setup, context is null"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static StartScanDevice()V
    .locals 2

    sget-object v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-boolean v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    if-eqz v0, :cond_1

    const-string v0, "DeviceScanManager"

    const-string v1, "StartScanDevice"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    sget-object v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/moba/unityplugin/wifidetective/DeviceScanManager$1;

    invoke-direct {v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager$1;-><init>()V

    invoke-static {v0, v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->startScan(Landroid/content/Context;Lcom/moba/unityplugin/wifidetective/DeviceScanResult;)V

    return-void
.end method

.method static synthetic access$0()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDeviceList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$1()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    return v0
.end method

.method public static checkSignalStrength(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/moba/unityplugin/wifidetective/NetworkUtil;->checkSignalStrength(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static isDebug()Z
    .locals 1

    sget-boolean v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    return v0
.end method

.method public static mobileNetworkType(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moba/unityplugin/wifidetective/NetworkUtil;->mobileNetworkType(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static startScan(Landroid/content/Context;Lcom/moba/unityplugin/wifidetective/DeviceScanResult;)V
    .locals 3

    const-string v0, "DeviceScanManager"

    :try_start_0
    sget-boolean v1, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    if-eqz v1, :cond_0

    const-string v1, "StartScan001"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    sput-object p1, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mScanResult:Lcom/moba/unityplugin/wifidetective/DeviceScanResult;

    new-instance p1, Lcom/moba/unityplugin/wifidetective/CustomHandlerThread;

    const-string v1, "DeviceScanThread"

    const-class v2, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    invoke-direct {p1, v1, v2}, Lcom/moba/unityplugin/wifidetective/CustomHandlerThread;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    sput-object p1, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mHandlerThread:Lcom/moba/unityplugin/wifidetective/CustomHandlerThread;

    invoke-virtual {p1}, Lcom/moba/unityplugin/wifidetective/CustomHandlerThread;->start()V

    sget-object p1, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mHandlerThread:Lcom/moba/unityplugin/wifidetective/CustomHandlerThread;

    invoke-virtual {p1}, Lcom/moba/unityplugin/wifidetective/CustomHandlerThread;->isReady()V

    sget-object p1, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mHandlerThread:Lcom/moba/unityplugin/wifidetective/CustomHandlerThread;

    invoke-virtual {p1}, Lcom/moba/unityplugin/wifidetective/CustomHandlerThread;->getLooperHandler()Landroid/os/Handler;

    move-result-object p1

    check-cast p1, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    sput-object p1, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDeviceScanHandler:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    sget-object v1, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mGameObjectName:Ljava/lang/String;

    sget-object v2, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mScanCallbackName:Ljava/lang/String;

    invoke-virtual {p1, p0, v1, v2}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDeviceScanHandler:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->sendMessage(Landroid/os/Message;)Z

    sget-boolean p0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    if-eqz p0, :cond_1

    const-string p0, "StartScan005"

    invoke-static {v0, p0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    sget-boolean p1, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "DeviceScanManager startScan:"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static startTraceRoute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "DeviceScanManager"

    const-string/jumbo v1, "startTraceRoute START:"

    invoke-static {v0, v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogDebug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->getInstance()Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lcom/moba/unityplugin/wifidetective/LDNetTraceRoute;->startTraceRoute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static stopScan()V
    .locals 3

    :try_start_0
    sget-object v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mHandlerThread:Lcom/moba/unityplugin/wifidetective/CustomHandlerThread;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDeviceScanHandler:Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/moba/unityplugin/wifidetective/DeviceScanHandler;->sendMessage(Landroid/os/Message;)Z

    sget-object v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mHandlerThread:Lcom/moba/unityplugin/wifidetective/CustomHandlerThread;

    invoke-virtual {v0}, Lcom/moba/unityplugin/wifidetective/CustomHandlerThread;->quit()Z

    const/4 v0, 0x0

    sput-object v0, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mHandlerThread:Lcom/moba/unityplugin/wifidetective/CustomHandlerThread;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-boolean v1, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->mDebug:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DeviceScanManager stopScan:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DeviceScanManager"

    invoke-static {v1, v0}, Lcom/moba/unityplugin/wifidetective/DeviceScanManager;->LogWarn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public static unRegisterPhoneStateListener(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/moba/unityplugin/wifidetective/NetworkUtil;->unRegisterPhoneStateListener(Landroid/content/Context;)V

    return-void
.end method
