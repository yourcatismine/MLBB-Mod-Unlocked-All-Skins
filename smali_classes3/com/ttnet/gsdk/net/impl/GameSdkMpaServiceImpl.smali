.class public final Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;
.super Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;
.source "GameSdkMpaServiceImpl.java"


# annotations
.annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/JNINamespace;
    value = "cronet"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "GameSdkMpaServiceImpl"


# instance fields
.field private mAccAddressCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ISetAddressCallback;

.field private mInitCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;

.field private mMpaServiceAdapter:J

.field private final mMpaServiceAdapterLock:Ljava/lang/Object;

.field private mRequestContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

.field private mStopCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/ttnet/gsdk/net/impl/GameSdkContext;)V
    .locals 1

    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mMpaServiceAdapterLock:Ljava/lang/Object;

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mRequestContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    return-void
.end method

.method static synthetic access$000(Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;)Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;
    .locals 0

    iget-object p0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mInitCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;

    return-object p0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;)Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ISetAddressCallback;
    .locals 0

    iget-object p0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mAccAddressCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ISetAddressCallback;

    return-object p0
.end method

.method static synthetic access$300(Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;)Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;
    .locals 0

    iget-object p0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mStopCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;

    return-object p0
.end method

.method private native nativeCommand(JLjava/lang/String;Ljava/lang/String;)V
    .annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/NativeClassQualifiedName;
        value = "GameSdkMpaServiceAdapter"
    .end annotation
.end method

.method private native nativeCreateMpaServiceAdapter(J)J
.end method

.method private native nativeInit(J)V
    .annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/NativeClassQualifiedName;
        value = "GameSdkMpaServiceAdapter"
    .end annotation
.end method

.method private native nativeSetAccAddress(J[Ljava/lang/String;Ljava/lang/String;Z)V
    .annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/NativeClassQualifiedName;
        value = "GameSdkMpaServiceAdapter"
    .end annotation
.end method

.method private native nativeStart(JLjava/lang/String;)V
    .annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/NativeClassQualifiedName;
        value = "GameSdkMpaServiceAdapter"
    .end annotation
.end method

.method private native nativeStop(JLjava/lang/String;)V
    .annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/NativeClassQualifiedName;
        value = "GameSdkMpaServiceAdapter"
    .end annotation
.end method

.method private onInitFinish(ZLjava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$1;-><init>(Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;ZLjava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->postToSubThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private onSetAccAddressFinish(ZLjava/lang/String;Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$2;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$2;-><init>(Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;ZLjava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->postToSubThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private onStopped(ZLjava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$3;

    invoke-direct {v0, p0, p1, p2}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl$3;-><init>(Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;ZLjava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->postToSubThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private postToSubThread(Ljava/lang/Runnable;)V
    .locals 1

    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    const-string p1, "GameSdkMpaService_Thread"

    invoke-virtual {v0, p1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method public command(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mMpaServiceAdapterLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mMpaServiceAdapter:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    invoke-direct {p0, v1, v2, p1, p2}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->nativeCommand(JLjava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public init()V
    .locals 6

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mMpaServiceAdapterLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mMpaServiceAdapter:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    iget-object v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mRequestContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    invoke-virtual {v1}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->getGameSdkContextAdapter()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->nativeCreateMpaServiceAdapter(J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mMpaServiceAdapter:J

    :cond_0
    iget-wide v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mMpaServiceAdapter:J

    invoke-direct {p0, v1, v2}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->nativeInit(J)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public registerCallbacks(Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ISetAddressCallback;Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;)V
    .locals 0

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mInitCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;

    :cond_0
    if-eqz p2, :cond_1

    iput-object p2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mAccAddressCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ISetAddressCallback;

    :cond_1
    if-eqz p3, :cond_2

    iput-object p3, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mStopCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;

    :cond_2
    return-void
.end method

.method public setAccAddress(Ljava/util/List;Ljava/lang/String;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mMpaServiceAdapterLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mMpaServiceAdapter:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, [Ljava/lang/String;

    move-object v1, p0

    move-object v5, p2

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->nativeSetAccAddress(J[Ljava/lang/String;Ljava/lang/String;Z)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public start(Ljava/lang/String;)V
    .locals 6

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mMpaServiceAdapterLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mMpaServiceAdapter:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    invoke-direct {p0, v1, v2, p1}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->nativeStart(JLjava/lang/String;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public stop(Ljava/lang/String;)V
    .locals 6

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mMpaServiceAdapterLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->mMpaServiceAdapter:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    invoke-direct {p0, v1, v2, p1}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;->nativeStop(JLjava/lang/String;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
