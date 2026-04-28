.class public Lcom/benchmark/netUtils/NetworkManager;
.super Ljava/lang/Object;
.source "NetworkManager.java"


# static fields
.field private static volatile INSTANCE:Lcom/benchmark/netUtils/NetworkManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private createOKHttpClient()V
    .locals 0

    return-void
.end method

.method public static declared-synchronized getINSTANCE()Lcom/benchmark/netUtils/NetworkManager;
    .locals 2

    const-class v0, Lcom/benchmark/netUtils/NetworkManager;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/benchmark/netUtils/NetworkManager;->INSTANCE:Lcom/benchmark/netUtils/NetworkManager;

    if-nez v1, :cond_0

    new-instance v1, Lcom/benchmark/netUtils/NetworkManager;

    invoke-direct {v1}, Lcom/benchmark/netUtils/NetworkManager;-><init>()V

    sput-object v1, Lcom/benchmark/netUtils/NetworkManager;->INSTANCE:Lcom/benchmark/netUtils/NetworkManager;

    :cond_0
    sget-object v1, Lcom/benchmark/netUtils/NetworkManager;->INSTANCE:Lcom/benchmark/netUtils/NetworkManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public createService(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public downloadFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getCommonParam()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public init(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
