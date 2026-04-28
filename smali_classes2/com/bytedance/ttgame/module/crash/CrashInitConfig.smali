.class public Lcom/bytedance/ttgame/module/crash/CrashInitConfig;
.super Ljava/lang/Object;
.source "CrashInitConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    }
.end annotation


# instance fields
.field private final aid:Ljava/lang/String;

.field private final allowSubProcessSubmit:Z

.field private final appName:Ljava/lang/String;

.field private final channel:Ljava/lang/String;

.field private final crashUploadHandler:Lcom/bytedance/crash/upload/CrashUploadHandler;

.field private final debug:Z

.field private final deviceId:Ljava/lang/String;

.field private final disableInternalAppMonitorInit:Z

.field private final disableInternalSdkMonitorInit:Z

.field private final emulatorType:Ljava/lang/String;

.field private final enableAnrCheck:Z

.field private final enableNewAnrMonitor:Z

.field private final gameActivityName:Ljava/lang/String;

.field private final isEmulator:Z

.field private final isGameProcess:Z

.field private final listener:Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;

.field private final networkClient:Lcom/bytedance/ttgame/module/crash/INetworkClient;

.field private final networkClientListener:Lcom/bytedance/ttgame/module/crash/OnNetworkClientListener;

.field private final params:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final serverRegion:Ljava/lang/Integer;

.field private final urlConfig:Lcom/ss/android/common/applog/UrlConfig;

.field private final useDefaultDeviceId:Z

.field private final userId:Ljava/lang/String;


# direct methods
.method private constructor <init>(ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Integer;Ljava/util/Map;Lcom/ss/android/common/applog/UrlConfig;Lcom/bytedance/ttgame/module/crash/INetworkClient;Ljava/lang/String;Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;Lcom/bytedance/crash/upload/CrashUploadHandler;ZZZLcom/bytedance/ttgame/module/crash/OnNetworkClientListener;ZZ)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZ",
            "Ljava/lang/Integer;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/ss/android/common/applog/UrlConfig;",
            "Lcom/bytedance/ttgame/module/crash/INetworkClient;",
            "Ljava/lang/String;",
            "Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;",
            "Lcom/bytedance/crash/upload/CrashUploadHandler;",
            "ZZZ",
            "Lcom/bytedance/ttgame/module/crash/OnNetworkClientListener;",
            "ZZ)V"
        }
    .end annotation

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move v1, p1

    iput-boolean v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->debug:Z

    move v1, p2

    iput-boolean v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isEmulator:Z

    move-object v1, p3

    iput-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->emulatorType:Ljava/lang/String;

    move-object v1, p4

    iput-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->gameActivityName:Ljava/lang/String;

    move-object v1, p5

    iput-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->aid:Ljava/lang/String;

    move-object v1, p6

    iput-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->deviceId:Ljava/lang/String;

    move-object v1, p7

    iput-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->userId:Ljava/lang/String;

    move-object v1, p8

    iput-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->channel:Ljava/lang/String;

    move v1, p9

    iput-boolean v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isGameProcess:Z

    move v1, p10

    iput-boolean v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->useDefaultDeviceId:Z

    move-object v1, p11

    iput-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->serverRegion:Ljava/lang/Integer;

    move-object v1, p12

    iput-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->params:Ljava/util/Map;

    move-object v1, p13

    iput-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->networkClient:Lcom/bytedance/ttgame/module/crash/INetworkClient;

    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->appName:Ljava/lang/String;

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->listener:Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;

    move-object/from16 v1, p17

    iput-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->crashUploadHandler:Lcom/bytedance/crash/upload/CrashUploadHandler;

    move/from16 v1, p18

    iput-boolean v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->allowSubProcessSubmit:Z

    move/from16 v1, p19

    iput-boolean v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->disableInternalSdkMonitorInit:Z

    move/from16 v1, p20

    iput-boolean v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->disableInternalAppMonitorInit:Z

    move-object/from16 v1, p21

    iput-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->networkClientListener:Lcom/bytedance/ttgame/module/crash/OnNetworkClientListener;

    move/from16 v1, p22

    iput-boolean v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->enableNewAnrMonitor:Z

    move/from16 v1, p23

    iput-boolean v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->enableAnrCheck:Z

    return-void
.end method

.method synthetic constructor <init>(ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Integer;Ljava/util/Map;Lcom/ss/android/common/applog/UrlConfig;Lcom/bytedance/ttgame/module/crash/INetworkClient;Ljava/lang/String;Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;Lcom/bytedance/crash/upload/CrashUploadHandler;ZZZLcom/bytedance/ttgame/module/crash/OnNetworkClientListener;ZZLcom/bytedance/ttgame/module/crash/CrashInitConfig$1;)V
    .locals 0

    invoke-direct/range {p0 .. p23}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;-><init>(ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Integer;Ljava/util/Map;Lcom/ss/android/common/applog/UrlConfig;Lcom/bytedance/ttgame/module/crash/INetworkClient;Ljava/lang/String;Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;Lcom/bytedance/crash/upload/CrashUploadHandler;ZZZLcom/bytedance/ttgame/module/crash/OnNetworkClientListener;ZZ)V

    return-void
.end method


# virtual methods
.method public final getAid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->aid:Ljava/lang/String;

    return-object v0
.end method

.method public getAppName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->appName:Ljava/lang/String;

    return-object v0
.end method

.method public final getChannel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->channel:Ljava/lang/String;

    return-object v0
.end method

.method public getCrashUploadHandler()Lcom/bytedance/crash/upload/CrashUploadHandler;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->crashUploadHandler:Lcom/bytedance/crash/upload/CrashUploadHandler;

    return-object v0
.end method

.method public final getDebug()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->debug:Z

    return v0
.end method

.method public getDeviceConfigListener()Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->listener:Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;

    return-object v0
.end method

.method public final getDeviceId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->deviceId:Ljava/lang/String;

    return-object v0
.end method

.method public final getEmulatorType()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->emulatorType:Ljava/lang/String;

    return-object v0
.end method

.method public final getGameActivityName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->gameActivityName:Ljava/lang/String;

    return-object v0
.end method

.method public getNetworkClient()Lcom/bytedance/ttgame/module/crash/INetworkClient;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->networkClient:Lcom/bytedance/ttgame/module/crash/INetworkClient;

    return-object v0
.end method

.method public getNetworkClientListener()Lcom/bytedance/ttgame/module/crash/OnNetworkClientListener;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->networkClientListener:Lcom/bytedance/ttgame/module/crash/OnNetworkClientListener;

    return-object v0
.end method

.method public final getParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->params:Ljava/util/Map;

    return-object v0
.end method

.method public final getServerRegion()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->serverRegion:Ljava/lang/Integer;

    return-object v0
.end method

.method public getUrlConfig()Lcom/ss/android/common/applog/UrlConfig;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    return-object v0
.end method

.method public final getUserId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->userId:Ljava/lang/String;

    return-object v0
.end method

.method public isAllowSubProcessSubmit()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->allowSubProcessSubmit:Z

    return v0
.end method

.method public isDebug()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->debug:Z

    return v0
.end method

.method public isDisableInternalAppMonitorInit()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->disableInternalAppMonitorInit:Z

    return v0
.end method

.method public isDisableInternalSdkMonitorInit()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->disableInternalSdkMonitorInit:Z

    return v0
.end method

.method public final isEmulator()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isEmulator:Z

    return v0
.end method

.method public isEnableAnrCheck()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->enableAnrCheck:Z

    return v0
.end method

.method public isEnableNewAnrMonitor()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->enableNewAnrMonitor:Z

    return v0
.end method

.method public final isGameProcess()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isGameProcess:Z

    return v0
.end method

.method public isUseDefaultDeviceId()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->useDefaultDeviceId:Z

    return v0
.end method
