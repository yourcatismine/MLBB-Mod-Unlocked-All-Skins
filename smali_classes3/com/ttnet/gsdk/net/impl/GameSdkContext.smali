.class public Lcom/ttnet/gsdk/net/impl/GameSdkContext;
.super Ljava/lang/Object;
.source "GameSdkContext.java"


# annotations
.annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/JNINamespace;
    value = "cronet"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;
    }
.end annotation


# static fields
.field private static final LOG_DEBUG:I = -0x1

.field private static final LOG_NONE:I = 0x3

.field private static final LOG_TAG:Ljava/lang/String; = "GameSdkContext"

.field private static final LOG_VERBOSE:I = -0x2


# instance fields
.field private mAppInfoProvider:Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;

.field private mAppMonitorProvider:Lcom/ttnet/gsdk/net/impl/GameSdkMonitorProvider;

.field private mGameSdkContextAdapter:J

.field private final mInitCompleted:Landroid/os/ConditionVariable;

.field private final mLock:Ljava/lang/Object;

.field private mNetworkThread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mLock:Ljava/lang/Object;

    new-instance v1, Landroid/os/ConditionVariable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/os/ConditionVariable;-><init>(Z)V

    iput-object v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mInitCompleted:Landroid/os/ConditionVariable;

    invoke-virtual {p1}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->ensureInitialized(Landroid/content/Context;Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;)V

    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkContextJni;->get()Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;

    move-result-object v1

    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->getLoggingLevel()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;->setMinLogLevel(I)I

    invoke-virtual {p1}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->getAppInfoProvider()Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;

    move-result-object v1

    iput-object v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mAppInfoProvider:Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;

    invoke-virtual {p1}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->getAppMonitorProvider()Lcom/ttnet/gsdk/net/impl/GameSdkMonitorProvider;

    move-result-object v1

    iput-object v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mAppMonitorProvider:Lcom/ttnet/gsdk/net/impl/GameSdkMonitorProvider;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkContextJni;->get()Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;

    move-result-object v1

    invoke-static {p1}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->createNativeGameSdkContextConfig(Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;)J

    move-result-wide v2

    invoke-interface {v1, v2, v3}, Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;->createGameSdkContextAdapter(J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mGameSdkContextAdapter:J

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-eqz p1, :cond_0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/PowerMonitor;->create()V

    new-instance p1, Lcom/ttnet/gsdk/net/impl/GameSdkContext$1;

    invoke-direct {p1, p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContext$1;-><init>(Lcom/ttnet/gsdk/net/impl/GameSdkContext;)V

    invoke-static {p1}, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->postToInitThread(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v1, "Context Adapter creation failed."

    invoke-direct {p1, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method static synthetic access$000(Lcom/ttnet/gsdk/net/impl/GameSdkContext;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$100(Lcom/ttnet/gsdk/net/impl/GameSdkContext;)J
    .locals 2

    iget-wide v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mGameSdkContextAdapter:J

    return-wide v0
.end method

.method private checkHaveAdapter()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->haveGameSdkContextAdapter()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Engine is shut down."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static createNativeGameSdkContextConfig(Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;)J
    .locals 4

    const-string v0, ""

    :try_start_0
    invoke-virtual {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_2

    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v3, "gsdk"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "create root storage path fail"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    :cond_2
    :goto_1
    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkContextJni;->get()Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;

    move-result-object v1

    invoke-virtual {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->verboseLogEnabled()Z

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->threadPriority(I)I

    move-result v3

    invoke-interface {v1, v2, v0, v3}, Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;->createGameSdkContextConfig(ZLjava/lang/String;I)J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->getGetDomainDefaultJSON()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkContextJni;->get()Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;

    move-result-object v2

    invoke-interface {v2, v0, v1, p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;->setGetDomainDefaultJSON(JLjava/lang/String;)V

    :cond_3
    return-wide v0
.end method

.method private getLoggingLevel()I
    .locals 2

    sget-object v0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->LOG_TAG:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/ttnet/gsdk/org/chromium/base/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, -0x2

    goto :goto_0

    :cond_0
    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/ttnet/gsdk/org/chromium/base/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, -0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    :goto_0
    return v0
.end method

.method private haveGameSdkContextAdapter()Z
    .locals 5

    iget-wide v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mGameSdkContextAdapter:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private initNetworkThread()V
    .locals 3

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mNetworkThread:Ljava/lang/Thread;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ChromiumNet"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-static {v2}, Landroid/os/Process;->getThreadPriority(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    return-void
.end method

.method private onContextInitCompleted()V
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mInitCompleted:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method

.method private onGetAppInfo()Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mAppInfoProvider:Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;->getAppInfo()Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider$AppInfo;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private onSendAppMonitorEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mAppMonitorProvider:Lcom/ttnet/gsdk/net/impl/GameSdkMonitorProvider;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/ttnet/gsdk/net/impl/GameSdkMonitorProvider;->sendAppMonitorEvent(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected createNetDiagnosisRequest(Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;Ljava/util/concurrent/Executor;ILjava/util/List;III)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;",
            "Ljava/util/concurrent/Executor;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;III)",
            "Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;"
        }
    .end annotation

    new-instance v9, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;

    move-object v0, v9

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;-><init>(Lcom/ttnet/gsdk/net/impl/GameSdkContext;Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;Ljava/util/concurrent/Executor;ILjava/util/List;III)V

    return-object v9
.end method

.method public createTTMnaService()Lcom/ttnet/gsdk/net/impl/GameSdkMnaService;
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;

    invoke-direct {v0, p0}, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;-><init>(Lcom/ttnet/gsdk/net/impl/GameSdkContext;)V

    return-object v0
.end method

.method public createTTMpaService()Lcom/ttnet/gsdk/net/impl/GameSdkMpaService;
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;

    invoke-direct {v0, p0}, Lcom/ttnet/gsdk/net/impl/GameSdkMpaServiceImpl;-><init>(Lcom/ttnet/gsdk/net/impl/GameSdkContext;)V

    return-object v0
.end method

.method public getGameSdkContextAdapter()J
    .locals 3

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->checkHaveAdapter()V

    iget-wide v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mGameSdkContextAdapter:J

    monitor-exit v0

    return-wide v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public isNetworkThread(Ljava/lang/Thread;)Z
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mNetworkThread:Ljava/lang/Thread;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public newNetDiagnosisRequestBuilder(Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;Ljava/util/concurrent/Executor;)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;

    invoke-direct {v0, p1, p2, p0}, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;-><init>(Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;Ljava/util/concurrent/Executor;Lcom/ttnet/gsdk/net/impl/GameSdkContext;)V

    return-object v0
.end method

.method public registerAppInfoProvider(Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;)V
    .locals 0

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mAppInfoProvider:Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;

    return-void
.end method

.method public reportNetDiagnosisUserLog(Ljava/lang/String;)V
    .locals 3

    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkContextJni;->get()Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;

    move-result-object v0

    iget-wide v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mGameSdkContextAdapter:J

    invoke-interface {v0, v1, v2, p0, p1}, Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;->reportNetDiagnosisUserLog(JLcom/ttnet/gsdk/net/impl/GameSdkContext;Ljava/lang/String;)V

    return-void
.end method

.method public shutdown()V
    .locals 4

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->checkHaveAdapter()V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    iget-object v2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mNetworkThread:Ljava/lang/Thread;

    if-eq v1, v2, :cond_1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mInitCompleted:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->block()V

    iget-object v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mLock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_1
    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->haveGameSdkContextAdapter()Z

    move-result v0

    if-nez v0, :cond_0

    monitor-exit v1

    return-void

    :cond_0
    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkContextJni;->get()Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;

    move-result-object v0

    iget-wide v2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mGameSdkContextAdapter:J

    invoke-interface {v0, v2, v3, p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContext$Natives;->destroy(JLcom/ttnet/gsdk/net/impl/GameSdkContext;)V

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->mGameSdkContextAdapter:J

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_1
    :try_start_2
    new-instance v1, Ljava/lang/IllegalThreadStateException;

    const-string v2, "Cannot shutdown from network thread."

    invoke-direct {v1, v2}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method
