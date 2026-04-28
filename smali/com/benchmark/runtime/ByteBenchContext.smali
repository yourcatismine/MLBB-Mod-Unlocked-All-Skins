.class public Lcom/benchmark/runtime/ByteBenchContext;
.super Ljava/lang/Object;
.source "ByteBenchContext.java"


# static fields
.field private static volatile INSTANCE:Lcom/benchmark/runtime/ByteBenchContext; = null

.field private static final TAG:Ljava/lang/String; = "ByteBench"


# instance fields
.field private mAid:I

.field private mAppName:Ljava/lang/String;

.field private mAppVersion:Ljava/lang/String;

.field private mBaseUrl:Ljava/lang/String;

.field private mBid:I

.field private mBoe:Z

.field private mContext:Landroid/content/Context;

.field private mDeviceModel:Ljava/lang/String;

.field private mDid:Ljava/lang/String;

.field private mIsInit:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsInitConfig:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsOpenDebugTools:Z

.field private mIsOpenRuleEngine:Z

.field private mIsOpenRuntimeDecision:Z

.field private mLibraInfo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mLogLevel:B

.field private mOpenRealTimeDecision:Z

.field private mPerformanceDetect:Z

.field private mPort:Lcom/benchmark/runtime/nativePort/ByteBenchContextPort;

.field private mRefactor:Z

.field private mStatus:I

.field private mUid:Ljava/lang/String;

.field private mUpdateVersionCode:J

.field private mWorkspace:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->loadLibs()V

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->isLibsLoaded()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/benchmark/tools/BXByteBenchLibsLoader;->loadLibs()V

    :cond_0
    new-instance v0, Lcom/benchmark/runtime/ByteBenchContext;

    invoke-direct {v0}, Lcom/benchmark/runtime/ByteBenchContext;-><init>()V

    sput-object v0, Lcom/benchmark/runtime/ByteBenchContext;->INSTANCE:Lcom/benchmark/runtime/ByteBenchContext;

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    iput v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mBid:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsOpenDebugTools:Z

    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsInit:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v2, Lcom/benchmark/runtime/nativePort/ByteBenchContextPort;

    invoke-direct {v2}, Lcom/benchmark/runtime/nativePort/ByteBenchContextPort;-><init>()V

    iput-object v2, p0, Lcom/benchmark/runtime/ByteBenchContext;->mPort:Lcom/benchmark/runtime/nativePort/ByteBenchContextPort;

    iput-boolean v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsOpenRuleEngine:Z

    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsInitConfig:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-boolean v1, p0, Lcom/benchmark/runtime/ByteBenchContext;->mPerformanceDetect:Z

    iput-boolean v1, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsOpenRuntimeDecision:Z

    const/4 v0, 0x7

    iput-byte v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mLogLevel:B

    iput-boolean v1, p0, Lcom/benchmark/runtime/ByteBenchContext;->mOpenRealTimeDecision:Z

    return-void
.end method

.method public static getInstance()Lcom/benchmark/runtime/ByteBenchContext;
    .locals 1

    sget-object v0, Lcom/benchmark/runtime/ByteBenchContext;->INSTANCE:Lcom/benchmark/runtime/ByteBenchContext;

    return-object v0
.end method

.method private initAllModules()V
    .locals 3

    iget-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/benchmark/BXRepoCenter;->init(Landroid/content/Context;)V

    invoke-static {}, Lcom/benchmark/netUtils/NetworkManager;->getINSTANCE()Lcom/benchmark/netUtils/NetworkManager;

    move-result-object v0

    iget-object v1, p0, Lcom/benchmark/runtime/ByteBenchContext;->mBaseUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/benchmark/netUtils/NetworkManager;->init(Ljava/lang/String;)V

    const-string v0, "ByteBench"

    iget-byte v1, p0, Lcom/benchmark/runtime/ByteBenchContext;->mLogLevel:B

    invoke-static {v0, v1}, Lcom/benchmark/tools/BXLogUtils;->setUp(Ljava/lang/String;B)V

    iget-byte v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mLogLevel:B

    invoke-static {v0}, Lcom/benchmark/port/nativePort/LogcatInvoker;->setLogLevel(B)V

    invoke-static {}, Lcom/benchmark/network/BXNetWorkController;->init()V

    invoke-static {}, Lcom/benchmark/port/nativePort/ApplogUtilsInvoker;->Init()V

    iget-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/benchmark/BXMonitorCenter;->init(Landroid/content/Context;)V

    invoke-static {}, Lcom/benchmark/strategy/BXDataProvider;->getInstance()Lcom/benchmark/strategy/BXDataProvider;

    move-result-object v0

    iget-object v1, p0, Lcom/benchmark/runtime/ByteBenchContext;->mWorkspace:Ljava/lang/String;

    iget-object v2, p0, Lcom/benchmark/runtime/ByteBenchContext;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1, v2}, Lcom/benchmark/strategy/BXDataProvider;->init(Ljava/lang/String;Landroid/content/Context;)I

    invoke-static {}, Lcom/benchmark/strategy/BXDataProvider;->getInstance()Lcom/benchmark/strategy/BXDataProvider;

    move-result-object v0

    iget-boolean v1, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsOpenRuntimeDecision:Z

    invoke-virtual {v0, v1}, Lcom/benchmark/strategy/BXDataProvider;->isOpenRuntimeDecision(Z)V

    return-void
.end method

.method private initByConfiguration(Lcom/benchmark/ByteBenchConfiguration;)V
    .locals 2

    invoke-virtual {p1}, Lcom/benchmark/ByteBenchConfiguration;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/benchmark/ByteBenchConfiguration;->getDeviceModel()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mDeviceModel:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/benchmark/ByteBenchConfiguration;->getStatus()I

    move-result v0

    iput v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mStatus:I

    invoke-virtual {p1}, Lcom/benchmark/ByteBenchConfiguration;->getAid()I

    move-result v0

    iput v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mAid:I

    invoke-virtual {p1}, Lcom/benchmark/ByteBenchConfiguration;->getAppName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mAppName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/benchmark/ByteBenchConfiguration;->getAppVersion()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mAppVersion:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/benchmark/ByteBenchConfiguration;->getUpdateVersionCode()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mUpdateVersionCode:J

    invoke-virtual {p1}, Lcom/benchmark/ByteBenchConfiguration;->getDid()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mDid:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/benchmark/ByteBenchConfiguration;->getUid()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mUid:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/benchmark/ByteBenchConfiguration;->getLogLevel()B

    move-result v0

    iput-byte v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mLogLevel:B

    invoke-virtual {p1}, Lcom/benchmark/ByteBenchConfiguration;->isOpenRuntimeDecision()Z

    move-result v0

    iput-boolean v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsOpenRuntimeDecision:Z

    invoke-virtual {p1}, Lcom/benchmark/ByteBenchConfiguration;->getWorkspace()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mWorkspace:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/benchmark/ByteBenchConfiguration;->getBaseUrl()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mBaseUrl:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/benchmark/ByteBenchConfiguration;->getLibraInfo()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mLibraInfo:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/benchmark/ByteBenchConfiguration;->isOpenDebugTools()Z

    move-result p1

    iput-boolean p1, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsOpenDebugTools:Z

    iget-object p1, p0, Lcom/benchmark/runtime/ByteBenchContext;->mPort:Lcom/benchmark/runtime/nativePort/ByteBenchContextPort;

    invoke-virtual {p1, p0}, Lcom/benchmark/runtime/nativePort/ByteBenchContextPort;->nativeInit(Lcom/benchmark/runtime/ByteBenchContext;)V

    invoke-direct {p0}, Lcom/benchmark/runtime/ByteBenchContext;->initAllModules()V

    const-string p1, "ByteBench"

    const-string v0, "ByteBench init"

    invoke-static {p1, v0}, Lcom/benchmark/tools/BXLogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getAid()I
    .locals 1

    iget v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mAid:I

    return v0
.end method

.method public getAppName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mAppName:Ljava/lang/String;

    return-object v0
.end method

.method public getAppVersion()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mAppVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getBaseUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mBaseUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getBid()I
    .locals 1

    iget v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mBid:I

    return v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getDeviceModel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mDeviceModel:Ljava/lang/String;

    return-object v0
.end method

.method public getDid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mDid:Ljava/lang/String;

    return-object v0
.end method

.method public getLibraInfo()Ljava/util/Map;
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

    iget-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mLibraInfo:Ljava/util/Map;

    return-object v0
.end method

.method public getLogLevel()B
    .locals 1

    iget-byte v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mLogLevel:B

    return v0
.end method

.method public getStatus()I
    .locals 1

    iget v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mStatus:I

    return v0
.end method

.method public getUid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mUid:Ljava/lang/String;

    return-object v0
.end method

.method public getUpdateVersionCode()J
    .locals 2

    iget-wide v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mUpdateVersionCode:J

    return-wide v0
.end method

.method public getWorkspace()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mWorkspace:Ljava/lang/String;

    return-object v0
.end method

.method public isInitConfig()Z
    .locals 1

    iget-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsInitConfig:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public isIsOpenRuntimeDecision()Z
    .locals 1

    iget-boolean v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsOpenRuntimeDecision:Z

    return v0
.end method

.method public isOpenDebugTools()Z
    .locals 1

    iget-boolean v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsOpenDebugTools:Z

    return v0
.end method

.method public isOpenRuleEngine()Z
    .locals 1

    iget-boolean v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsOpenRuleEngine:Z

    return v0
.end method

.method public isPerformanceDetect()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public preInit()Z
    .locals 3

    invoke-static {}, Lcom/benchmark/port/ByteBench;->isInit()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsInit:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    :cond_1
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsInit:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/benchmark/port/ByteBench;->getConfiguration()Lcom/benchmark/ByteBenchConfiguration;

    move-result-object v0

    if-nez v0, :cond_2

    monitor-exit p0

    return v1

    :cond_2
    invoke-direct {p0, v0}, Lcom/benchmark/runtime/ByteBenchContext;->initByConfiguration(Lcom/benchmark/ByteBenchConfiguration;)V

    iget-object v0, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsInit:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_3
    monitor-exit p0

    return v2

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public setAid(I)V
    .locals 0

    iput p1, p0, Lcom/benchmark/runtime/ByteBenchContext;->mAid:I

    return-void
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/benchmark/runtime/ByteBenchContext;->mContext:Landroid/content/Context;

    return-void
.end method

.method public setIsOpenRuleEngine(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsOpenRuleEngine:Z

    iget-object p1, p0, Lcom/benchmark/runtime/ByteBenchContext;->mIsInitConfig:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public setLogLevel(B)V
    .locals 0

    iput-byte p1, p0, Lcom/benchmark/runtime/ByteBenchContext;->mLogLevel:B

    return-void
.end method
