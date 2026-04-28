.class public Lcom/monitor/cloudmessage/a;
.super Ljava/lang/Object;
.source "CloudMessageManager.java"


# static fields
.field private static volatile a:Lcom/monitor/cloudmessage/a;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dumpFileDir()Ljava/io/File;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getAid()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public static getBlackListForCloudContrlInf()[Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getDumpFileDir()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public static getInstance()Lcom/monitor/cloudmessage/a;
    .locals 2

    sget-object v0, Lcom/monitor/cloudmessage/a;->a:Lcom/monitor/cloudmessage/a;

    if-nez v0, :cond_1

    const-class v0, Lcom/monitor/cloudmessage/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/monitor/cloudmessage/a;->a:Lcom/monitor/cloudmessage/a;

    if-nez v1, :cond_0

    new-instance v1, Lcom/monitor/cloudmessage/a;

    invoke-direct {v1}, Lcom/monitor/cloudmessage/a;-><init>()V

    sput-object v1, Lcom/monitor/cloudmessage/a;->a:Lcom/monitor/cloudmessage/a;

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
    sget-object v0, Lcom/monitor/cloudmessage/a;->a:Lcom/monitor/cloudmessage/a;

    return-object v0
.end method

.method public static getUid()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public static getUpdateVersionCode()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 0

    return-void
.end method

.method public static isFetchDataWithSocket()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static setABTestConsumerSafely(Lcom/monitor/cloudmessage/callback/a;)V
    .locals 0

    return-void
.end method

.method public static setAid(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static setAlogConsumerSafely(Lcom/monitor/cloudmessage/callback/c;)V
    .locals 0

    return-void
.end method

.method public static setBlackListForCloudContrlInf([Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static setDumpFileDir(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static setFetchDataWithSocket(Z)V
    .locals 0

    return-void
.end method

.method public static setMonitorLogConsumerSafely(Lcom/monitor/cloudmessage/callback/f;)V
    .locals 0

    return-void
.end method

.method public static setPatchMessageConsumerSafely(Lcom/monitor/cloudmessage/callback/g;)V
    .locals 0

    return-void
.end method

.method public static setPluginMessageComsumerSafely(Lcom/monitor/cloudmessage/callback/h;)V
    .locals 0

    return-void
.end method

.method public static setRouteConsumerSafely(Lcom/monitor/cloudmessage/callback/i;)V
    .locals 0

    return-void
.end method

.method public static setTemplateConsumerSafely(Lcom/monitor/cloudmessage/callback/j;)V
    .locals 0

    return-void
.end method

.method public static setUid(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static setUpdateVersionCode(Ljava/lang/String;)V
    .locals 0

    return-void
.end method


# virtual methods
.method public getCommonParams()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getObverserList()Ljava/util/Enumeration;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public handleCloudMessage(Lcom/monitor/cloudmessage/entity/a;)V
    .locals 0

    return-void
.end method

.method public handleCloudMessage(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public handleCloudMessage([BLjava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public registerCloudMessageObverser(Lcom/monitor/cloudmessage/obversable/b;)V
    .locals 0

    return-void
.end method

.method public setCommandReiveObserver(Lcom/monitor/cloudmessage/callback/d;)V
    .locals 0

    return-void
.end method

.method public setCommonParams(Ljava/util/HashMap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public unregisterCloudMessageObverser(Lcom/monitor/cloudmessage/obversable/b;)V
    .locals 0

    return-void
.end method
