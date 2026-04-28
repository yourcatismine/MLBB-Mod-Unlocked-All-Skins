.class public Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;
.super Ljava/lang/Object;
.source "CronetMpaServiceImpl.java"

# interfaces
.implements Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService;


# static fields
.field private static final TAG:Ljava/lang/String; = "CronetMpaServiceImpl"


# instance fields
.field private mCronetAccAddressCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ISetAddressCallback;

.field private mCronetInitCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;

.field private mCronetStopCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;

.field private mOuterAccAddressCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;

.field private mOuterInitCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;

.field private mOuterStopCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;

.field private mStarted:Z

.field private mTTNetMpaService:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;

.field private sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl$1;

    invoke-direct {v0, p0}, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl$1;-><init>(Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;)V

    iput-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mCronetInitCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;

    new-instance v0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl$2;

    invoke-direct {v0, p0}, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl$2;-><init>(Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;)V

    iput-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mCronetAccAddressCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ISetAddressCallback;

    new-instance v0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl$3;

    invoke-direct {v0, p0}, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl$3;-><init>(Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;)V

    iput-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mCronetStopCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;

    return-void
.end method

.method static synthetic access$000(Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;)Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;
    .locals 0

    iget-object p0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mOuterInitCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;

    return-object p0
.end method

.method static synthetic access$100(Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;)Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;
    .locals 0

    iget-object p0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mOuterAccAddressCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;

    return-object p0
.end method

.method static synthetic access$200(Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;)Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;
    .locals 0

    iget-object p0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mOuterStopCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;

    return-object p0
.end method

.method private createMpaService()Z
    .locals 1

    invoke-direct {p0}, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->loadCronetKernel()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mTTNetMpaService:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    invoke-virtual {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->createTTMpaService()Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;

    move-result-object v0

    iput-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mTTNetMpaService:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private loadCronetKernel()Z
    .locals 2

    iget-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {v1}, Lorg/chromium/gsdk/engine/GameSdkClient;->tryCreateGameSdkContext(Z)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->getGameSdkContext()Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    move-result-object v0

    iput-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    return v1

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public command(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mTTNetMpaService:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;->command(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public init()V
    .locals 3

    iget-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mTTNetMpaService:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mOuterInitCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const-string v2, "Create MpaService Failed"

    invoke-interface {v0, v1, v2}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;->onFinish(ZLjava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;->init()V

    return-void
.end method

.method public registerCallbacks(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;)V
    .locals 1

    invoke-direct {p0}, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->createMpaService()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p1, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mOuterInitCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    const-string p3, "Create MpaService Failed"

    invoke-interface {p1, p2, p3}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;->onFinish(ZLjava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    if-eqz p1, :cond_2

    iput-object p1, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mOuterInitCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;

    :cond_2
    if-eqz p2, :cond_3

    iput-object p2, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mOuterAccAddressCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;

    :cond_3
    if-eqz p3, :cond_4

    iput-object p3, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mOuterStopCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;

    :cond_4
    iget-object p1, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mTTNetMpaService:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;

    iget-object p2, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mCronetInitCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;

    iget-object p3, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mCronetAccAddressCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ISetAddressCallback;

    iget-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mCronetStopCallback:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;

    invoke-virtual {p1, p2, p3, v0}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;->registerCallbacks(Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ISetAddressCallback;Lcom/ttnet/gsdk/net/impl/GameSdkMpaService$ICallback;)V

    return-void
.end method

.method public setAccAddress(Ljava/util/List;Ljava/lang/String;Z)V
    .locals 1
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

    iget-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mTTNetMpaService:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;

    if-nez v0, :cond_1

    iget-object p1, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mOuterAccAddressCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;

    if-eqz p1, :cond_0

    const/4 p3, 0x0

    const-string v0, "MPA service should init first."

    invoke-interface {p1, p3, v0, p2}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ISetAddressCallback;->onFinish(ZLjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    invoke-virtual {v0, p1, p2, p3}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;->setAccAddress(Ljava/util/List;Ljava/lang/String;Z)V

    return-void
.end method

.method public start(Ljava/lang/String;)V
    .locals 2

    const-class v0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mStarted:Z

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mStarted:Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mTTNetMpaService:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;->start(Ljava/lang/String;)V

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public stop(Ljava/lang/String;)V
    .locals 3

    const-class v0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mStarted:Z

    const/4 v2, 0x0

    if-nez v1, :cond_1

    iget-object p1, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mOuterStopCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;

    if-eqz p1, :cond_0

    const-string v1, "MPA service has stopped."

    invoke-interface {p1, v2, v1}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;->onFinish(ZLjava/lang/String;)V

    :cond_0
    monitor-exit v0

    return-void

    :cond_1
    iput-boolean v2, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mStarted:Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mTTNetMpaService:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mOuterStopCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;

    if-eqz v0, :cond_2

    const-string v1, "MPA service should init first."

    invoke-interface {v0, v2, v1}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mpa/IMpaService$ICallback;->onFinish(ZLjava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lorg/chromium/gsdk/mpa/CronetMpaServiceImpl;->mTTNetMpaService:Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;

    invoke-virtual {v0, p1}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;->stop(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
