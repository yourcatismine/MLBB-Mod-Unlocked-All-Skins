.class public Lcom/benchmark/port/ByteBench;
.super Ljava/lang/Object;
.source "ByteBench.java"


# static fields
.field private static sConfiguration:Lcom/benchmark/ByteBenchConfiguration;

.field private static volatile sIsInit:Z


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

.method public static getConfiguration()Lcom/benchmark/ByteBenchConfiguration;
    .locals 1

    sget-object v0, Lcom/benchmark/port/ByteBench;->sConfiguration:Lcom/benchmark/ByteBenchConfiguration;

    return-object v0
.end method

.method public static getNetworkPath()Ljava/lang/String;
    .locals 1

    const-string v0, "/bytebench/api/sdk/device/strategy/batch/v2"

    return-object v0
.end method

.method public static init(Lcom/benchmark/ByteBenchConfiguration;)V
    .locals 1

    sget-boolean v0, Lcom/benchmark/port/ByteBench;->sIsInit:Z

    if-nez v0, :cond_2

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    sput-object p0, Lcom/benchmark/port/ByteBench;->sConfiguration:Lcom/benchmark/ByteBenchConfiguration;

    invoke-virtual {p0}, Lcom/benchmark/ByteBenchConfiguration;->isOpenDebugTools()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {}, Lcom/benchmark/port/ByteBench;->initDebugTools()V

    :cond_1
    const/4 p0, 0x1

    sput-boolean p0, Lcom/benchmark/port/ByteBench;->sIsInit:Z

    :cond_2
    :goto_0
    return-void
.end method

.method private static initDebugTools()V
    .locals 0

    invoke-static {}, Lcom/benchmark/center/BXDebugToolsCenter;->initDebugTools()V

    return-void
.end method

.method public static isInit()Z
    .locals 2

    sget-boolean v0, Lcom/benchmark/port/ByteBench;->sIsInit:Z

    if-nez v0, :cond_0

    const-class v0, Lcom/benchmark/port/ByteBench;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/benchmark/BTCHServiceManager;->getConfigurationByService()Lcom/benchmark/ByteBenchConfiguration;

    move-result-object v1

    invoke-static {v1}, Lcom/benchmark/port/ByteBench;->init(Lcom/benchmark/ByteBenchConfiguration;)V

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_0
    :goto_0
    sget-boolean v0, Lcom/benchmark/port/ByteBench;->sIsInit:Z

    return v0
.end method

.method public static registerAppLogListener(Lcom/benchmark/tools/BTCListener$BTCAppLogListener;)V
    .locals 0

    invoke-static {p0}, Lcom/benchmark/center/BXAppLogCenter;->setListener(Lcom/benchmark/tools/BTCListener$BTCAppLogListener;)V

    return-void
.end method

.method public static registerNetTagListener(Lcom/benchmark/tools/BTCListener$BTCNetTagListener;)V
    .locals 0

    invoke-static {p0}, Lcom/benchmark/center/BXNetTagCenter;->setListener(Lcom/benchmark/tools/BTCListener$BTCNetTagListener;)V

    return-void
.end method

.method public static registerNetworkImp(Lcom/benchmark/network/IByteBenchNetWorker;)V
    .locals 0

    invoke-static {p0}, Lcom/benchmark/network/BXNetWorkController;->setNetWorkImp(Lcom/benchmark/network/IByteBenchNetWorker;)V

    return-void
.end method

.method public static registerSlardarListener(Lcom/benchmark/tools/BTCListener$BTCSlardarListener;)V
    .locals 0

    invoke-static {p0}, Lcom/benchmark/center/BXSladarCenter;->setListener(Lcom/benchmark/tools/BTCListener$BTCSlardarListener;)V

    return-void
.end method

.method public static setALogLevel(B)V
    .locals 0

    return-void
.end method
