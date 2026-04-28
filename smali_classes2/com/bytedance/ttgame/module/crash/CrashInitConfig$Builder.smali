.class public final Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
.super Ljava/lang/Object;
.source "CrashInitConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/ttgame/module/crash/CrashInitConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private aid:Ljava/lang/String;

.field private allowSubProcessSubmit:Z

.field private appName:Ljava/lang/String;

.field private channel:Ljava/lang/String;

.field private crashUploadHandler:Lcom/bytedance/crash/upload/CrashUploadHandler;

.field private debug:Z

.field private deviceId:Ljava/lang/String;

.field private disableInternalAppMonitorInit:Z

.field private disableInternalSdkMonitorInit:Z

.field private emulatorType:Ljava/lang/String;

.field private enableAnrCheck:Z

.field private enableNewAnrMonitor:Z

.field private gameActivityName:Ljava/lang/String;

.field private isEmulator:Z

.field private isGameProcess:Z

.field private listener:Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;

.field private networkClient:Lcom/bytedance/ttgame/module/crash/INetworkClient;

.field private networkClientListener:Lcom/bytedance/ttgame/module/crash/OnNetworkClientListener;

.field private params:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private serverRegion:I

.field private urlConfig:Lcom/ss/android/common/applog/UrlConfig;

.field private useDefaultDeviceId:Z

.field private userId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->debug:Z

    iput-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->isEmulator:Z

    const-string v1, ""

    iput-object v1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->emulatorType:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->deviceId:Ljava/lang/String;

    iput-object v1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->userId:Ljava/lang/String;

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->isGameProcess:Z

    iput-boolean v2, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->useDefaultDeviceId:Z

    const/4 v2, -0x1

    iput v2, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->serverRegion:I

    iput-object v1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->appName:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->allowSubProcessSubmit:Z

    iput-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->disableInternalSdkMonitorInit:Z

    iput-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->disableInternalAppMonitorInit:Z

    iput-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->enableNewAnrMonitor:Z

    iput-boolean v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->enableAnrCheck:Z

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->params:Ljava/util/Map;

    return-void
.end method

.method private checkValid()V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->gameActivityName:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->aid:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->channel:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->serverRegion:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Please set correct serverRegion, current is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->serverRegion:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Must set channel!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Must set aid!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Must set a gameActivityName!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public aid(Ljava/lang/String;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->aid:Ljava/lang/String;

    return-object p0
.end method

.method public allowSubProcessSubmit(Z)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->allowSubProcessSubmit:Z

    return-object p0
.end method

.method public appName(Ljava/lang/String;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->appName:Ljava/lang/String;

    return-object p0
.end method

.method public build()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;
    .locals 28

    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->checkValid()V

    new-instance v26, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-object/from16 v1, v26

    iget-boolean v2, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->debug:Z

    iget-boolean v3, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->isEmulator:Z

    iget-object v4, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->emulatorType:Ljava/lang/String;

    iget-object v5, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->gameActivityName:Ljava/lang/String;

    iget-object v6, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->aid:Ljava/lang/String;

    iget-object v7, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->deviceId:Ljava/lang/String;

    iget-object v8, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->userId:Ljava/lang/String;

    iget-object v9, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->channel:Ljava/lang/String;

    iget-boolean v10, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->isGameProcess:Z

    iget-boolean v11, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->useDefaultDeviceId:Z

    iget v12, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->serverRegion:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iget-object v13, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->params:Ljava/util/Map;

    iget-object v14, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    iget-object v15, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->networkClient:Lcom/bytedance/ttgame/module/crash/INetworkClient;

    move-object/from16 v27, v1

    iget-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->appName:Ljava/lang/String;

    move-object/from16 v16, v1

    iget-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->listener:Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;

    move-object/from16 v17, v1

    iget-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->crashUploadHandler:Lcom/bytedance/crash/upload/CrashUploadHandler;

    move-object/from16 v18, v1

    iget-boolean v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->allowSubProcessSubmit:Z

    move/from16 v19, v1

    iget-boolean v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->disableInternalSdkMonitorInit:Z

    move/from16 v20, v1

    iget-boolean v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->disableInternalAppMonitorInit:Z

    move/from16 v21, v1

    iget-object v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->networkClientListener:Lcom/bytedance/ttgame/module/crash/OnNetworkClientListener;

    move-object/from16 v22, v1

    iget-boolean v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->enableNewAnrMonitor:Z

    move/from16 v23, v1

    iget-boolean v1, v0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->enableAnrCheck:Z

    move/from16 v24, v1

    const/16 v25, 0x0

    move-object/from16 v1, v27

    invoke-direct/range {v1 .. v25}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;-><init>(ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Integer;Ljava/util/Map;Lcom/ss/android/common/applog/UrlConfig;Lcom/bytedance/ttgame/module/crash/INetworkClient;Ljava/lang/String;Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;Lcom/bytedance/crash/upload/CrashUploadHandler;ZZZLcom/bytedance/ttgame/module/crash/OnNetworkClientListener;ZZLcom/bytedance/ttgame/module/crash/CrashInitConfig$1;)V

    return-object v26
.end method

.method public channel(Ljava/lang/String;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->channel:Ljava/lang/String;

    return-object p0
.end method

.method public crashUploadHandler(Lcom/bytedance/crash/upload/CrashUploadHandler;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->crashUploadHandler:Lcom/bytedance/crash/upload/CrashUploadHandler;

    return-object p0
.end method

.method public debug(Z)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->debug:Z

    return-object p0
.end method

.method public deviceConfigReadyListener(Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->listener:Lcom/bytedance/ttgame/module/crash/OnDeviceConfigReadyListener;

    return-object p0
.end method

.method public deviceId(Ljava/lang/String;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->deviceId:Ljava/lang/String;

    return-object p0
.end method

.method public disableInternalAppMonitorInit(Z)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->disableInternalAppMonitorInit:Z

    return-object p0
.end method

.method public disableInternalSdkMonitorInit(Z)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->disableInternalSdkMonitorInit:Z

    return-object p0
.end method

.method public emulatorType(Ljava/lang/String;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->emulatorType:Ljava/lang/String;

    return-object p0
.end method

.method public enableAnrCheck(Z)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->enableAnrCheck:Z

    return-object p0
.end method

.method public enableNewAnrMonitor(Z)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->enableNewAnrMonitor:Z

    return-object p0
.end method

.method public gameActivityName(Ljava/lang/String;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->gameActivityName:Ljava/lang/String;

    return-object p0
.end method

.method public isEmulator(Z)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->isEmulator:Z

    return-object p0
.end method

.method public isGameProcess(Z)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->isGameProcess:Z

    return-object p0
.end method

.method public networkClient(Lcom/bytedance/ttgame/module/crash/INetworkClient;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->networkClient:Lcom/bytedance/ttgame/module/crash/INetworkClient;

    return-object p0
.end method

.method public networkClientListener(Lcom/bytedance/ttgame/module/crash/OnNetworkClientListener;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->networkClientListener:Lcom/bytedance/ttgame/module/crash/OnNetworkClientListener;

    return-object p0
.end method

.method public params(Ljava/util/Map;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;"
        }
    .end annotation

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->params:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_0
    return-object p0
.end method

.method public serverRegion(I)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->serverRegion:I

    return-object p0
.end method

.method public urlConfig(Lcom/ss/android/common/applog/UrlConfig;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->urlConfig:Lcom/ss/android/common/applog/UrlConfig;

    return-object p0
.end method

.method public useDefaultDeviceId(Z)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-boolean p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->useDefaultDeviceId:Z

    return-object p0
.end method

.method public userId(Ljava/lang/String;)Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashInitConfig$Builder;->userId:Ljava/lang/String;

    return-object p0
.end method
