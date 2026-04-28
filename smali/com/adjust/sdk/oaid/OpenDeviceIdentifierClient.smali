.class public Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient;
.super Ljava/lang/Object;
.source "OpenDeviceIdentifierClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient$Info;
    }
.end annotation


# static fields
.field private static final HUAWEI_PACKAGE_NAME:Ljava/lang/String; = "com.huawei.hwid"

.field private static final OAID_INTENT_ACTION:Ljava/lang/String; = "com.uodis.opendevice.OPENIDS_SERVICE"


# instance fields
.field private context:Landroid/content/Context;

.field private logger:Lcom/adjust/sdk/ILogger;

.field private maxWaitTime:J


# direct methods
.method private constructor <init>(Landroid/content/Context;Lcom/adjust/sdk/ILogger;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient;->logger:Lcom/adjust/sdk/ILogger;

    iput-wide p3, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient;->maxWaitTime:J

    return-void
.end method

.method private declared-synchronized getOaidInfo()Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient$Info;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient;->context:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient;->getServiceConnector(Landroid/content/Context;)Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    monitor-exit p0

    return-object v1

    :cond_0
    :try_start_1
    iget-wide v2, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient;->maxWaitTime:J

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v4}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->getOpenDeviceIdentifierService(JLjava/util/concurrent/TimeUnit;)Lcom/adjust/sdk/oaid/OpenDeviceIdentifierService;

    move-result-object v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->unbindAndReset()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v1

    :cond_1
    :try_start_2
    new-instance v0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient$Info;

    invoke-interface {v2}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierService;->getOaid()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierService;->isOaidTrackLimited()Z

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient$Info;-><init>(Ljava/lang/String;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public static getOaidInfo(Landroid/content/Context;Lcom/adjust/sdk/ILogger;J)Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient$Info;
    .locals 1

    :try_start_0
    new-instance v0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient;-><init>(Landroid/content/Context;Lcom/adjust/sdk/ILogger;J)V

    invoke-direct {v0}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient;->getOaidInfo()Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient$Info;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 p3, 0x0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    aput-object p0, p2, p3

    const-string p0, "Fail to read oaid, %s"

    invoke-interface {p1, p0, p2}, Lcom/adjust/sdk/ILogger;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private getServiceConnector(Landroid/content/Context;)Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;
    .locals 5

    iget-object v0, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient;->logger:Lcom/adjust/sdk/ILogger;

    invoke-static {p1, v0}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->getInstance(Landroid/content/Context;Lcom/adjust/sdk/ILogger;)Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->isServiceConnected()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.uodis.opendevice.OPENIDS_SERVICE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "com.huawei.hwid"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_0
    invoke-virtual {v0}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->shouldUnbind()V

    invoke-virtual {p1, v1, v0, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_2

    if-nez p1, :cond_1

    invoke-virtual {v0}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->unbindAndReset()V

    :cond_1
    return-object v0

    :cond_2
    if-nez p1, :cond_3

    :goto_0
    invoke-virtual {v0}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->unbindAndReset()V

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    :try_start_1
    iget-object v1, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient;->logger:Lcom/adjust/sdk/ILogger;

    const-string v4, "Fail to bind service %s"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v2

    invoke-interface {v1, v4, v3}, Lcom/adjust/sdk/ILogger;->error(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierClient;->logger:Lcom/adjust/sdk/ILogger;

    const-string v0, "OpenDeviceIdentifierService is not available to bind"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-interface {p1, v0, v1}, Lcom/adjust/sdk/ILogger;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p1, 0x0

    return-object p1

    :goto_2
    invoke-virtual {v0}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->unbindAndReset()V

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method
