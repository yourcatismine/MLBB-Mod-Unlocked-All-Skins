.class public Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;
.super Ljava/lang/Object;
.source "OpenDeviceIdentifierConnector.java"

# interfaces
.implements Landroid/content/ServiceConnection;
.implements Landroid/os/IBinder$DeathRecipient;


# static fields
.field private static volatile instance:Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;

.field private static final lockObject:Ljava/lang/Object;


# instance fields
.field private binders:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field

.field private context:Landroid/content/Context;

.field private logger:Lcom/adjust/sdk/ILogger;

.field private shouldUnbind:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->lockObject:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/adjust/sdk/ILogger;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->binders:Ljava/util/concurrent/BlockingQueue;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->shouldUnbind:Z

    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->binders:Ljava/util/concurrent/BlockingQueue;

    iput-object p1, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->logger:Lcom/adjust/sdk/ILogger;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;Lcom/adjust/sdk/ILogger;)Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;
    .locals 2

    sget-object v0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->instance:Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;

    if-nez v0, :cond_1

    const-class v0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->instance:Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;

    if-nez v1, :cond_0

    new-instance v1, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;

    invoke-direct {v1, p0, p1}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;-><init>(Landroid/content/Context;Lcom/adjust/sdk/ILogger;)V

    sput-object v1, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->instance:Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    sget-object p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->instance:Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;

    return-object p0
.end method

.method private reset()V
    .locals 5

    :try_start_0
    sget-object v0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->lockObject:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-object v1, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->binders:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1}, Ljava/util/concurrent/BlockingQueue;->clear()V

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->logger:Lcom/adjust/sdk/ILogger;

    const-string v2, "Fail to reset queue %s"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v4

    invoke-interface {v1, v2, v3}, Lcom/adjust/sdk/ILogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private set(Landroid/os/IBinder;)V
    .locals 4

    :try_start_0
    sget-object v0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->lockObject:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-object v1, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->binders:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1}, Ljava/util/concurrent/BlockingQueue;->clear()V

    iget-object v1, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->binders:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v1, p1}, Ljava/util/concurrent/BlockingQueue;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p1

    iget-object v0, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->logger:Lcom/adjust/sdk/ILogger;

    const-string v1, "Fail to add in queue %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v3

    invoke-interface {v0, v1, v2}, Lcom/adjust/sdk/ILogger;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public binderDied()V
    .locals 0

    invoke-virtual {p0}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->unbindAndReset()V

    return-void
.end method

.method public getOpenDeviceIdentifierService(JLjava/util/concurrent/TimeUnit;)Lcom/adjust/sdk/oaid/OpenDeviceIdentifierService;
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->binders:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v2, p1, p2, p3}, Ljava/util/concurrent/BlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/IBinder;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->logger:Lcom/adjust/sdk/ILogger;

    const-string p2, "Timed out waiting for OpenDeviceIdentifier service connection"

    new-array p3, v1, [Ljava/lang/Object;

    invoke-interface {p1, p2, p3}, Lcom/adjust/sdk/ILogger;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_0
    invoke-direct {p0, p1}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->set(Landroid/os/IBinder;)V

    invoke-static {p1}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/adjust/sdk/oaid/OpenDeviceIdentifierService;

    move-result-object p1

    return-object p1

    :catch_0
    move-exception p1

    iget-object p2, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->logger:Lcom/adjust/sdk/ILogger;

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p3, v1

    const-string p1, "Waiting for OpenDeviceIdentifier Service interrupted: %s"

    invoke-interface {p2, p1, p3}, Lcom/adjust/sdk/ILogger;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public isServiceConnected()Z
    .locals 1

    iget-object v0, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->binders:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public onBindingDied(Landroid/content/ComponentName;)V
    .locals 0

    invoke-virtual {p0}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->unbindAndReset()V

    return-void
.end method

.method public onNullBinding(Landroid/content/ComponentName;)V
    .locals 0

    invoke-virtual {p0}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->unbindAndReset()V

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    invoke-direct {p0, p2}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->set(Landroid/os/IBinder;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    invoke-direct {p0}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->reset()V

    return-void
.end method

.method public shouldUnbind()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->shouldUnbind:Z

    return-void
.end method

.method public declared-synchronized unbindAndReset()V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->shouldUnbind:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :try_start_1
    iput-boolean v0, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->shouldUnbind:Z

    invoke-direct {p0}, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->reset()V

    iget-object v1, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->context:Landroid/content/Context;

    invoke-virtual {v1, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    iget-object v2, p0, Lcom/adjust/sdk/oaid/OpenDeviceIdentifierConnector;->logger:Lcom/adjust/sdk/ILogger;

    const-string v3, "Fail to unbind %s"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v0

    invoke-interface {v2, v3, v4}, Lcom/adjust/sdk/ILogger;->error(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
