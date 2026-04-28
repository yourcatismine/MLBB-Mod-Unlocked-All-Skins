.class public final Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;
.super Lcom/ttnet/gsdk/net/impl/GameSdkMnaService;
.source "GameSdkMnaServiceImpl.java"


# annotations
.annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/JNINamespace;
    value = "cronet"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "GameSdkMnaServiceImpl"


# instance fields
.field private mMnaServiceAdapter:J

.field private final mMnaServiceAdapterLock:Ljava/lang/Object;

.field private mRequestContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/ttnet/gsdk/net/impl/GameSdkContext;)V
    .locals 5

    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkMnaService;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->mMnaServiceAdapterLock:Ljava/lang/Object;

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->mRequestContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->mMnaServiceAdapter:J

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->mRequestContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    invoke-virtual {p1}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->getGameSdkContextAdapter()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->nativeCreateMnaServiceAdapter(J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->mMnaServiceAdapter:J

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method static synthetic lambda$onFinished$0(Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;ZLjava/lang/String;)V
    .locals 0

    :try_start_0
    invoke-interface {p0, p1, p2}, Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;->onFinished(ZLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    sget-object p1, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->TAG:Ljava/lang/String;

    const-string p2, "Exception in callback: "

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private native nativeCreateMnaServiceAdapter(J)J
.end method

.method private native nativeIsEnabled(J)Z
    .annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/NativeClassQualifiedName;
        value = "GameSdkMnaServiceAdapter"
    .end annotation
.end method

.method private native nativeStart(JILjava/lang/String;[Ljava/lang/String;JILjava/lang/String;Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;)V
    .annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/NativeClassQualifiedName;
        value = "GameSdkMnaServiceAdapter"
    .end annotation
.end method

.method private native nativeStop(JLcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;)V
    .annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/NativeClassQualifiedName;
        value = "GameSdkMnaServiceAdapter"
    .end annotation
.end method

.method private onFinished(ZLjava/lang/String;Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;)V
    .locals 2

    if-nez p3, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkCommonUtil;->getCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p3, p1, p2}, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl$$ExternalSyntheticLambda0;-><init>(Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;ZLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public isEnabled()Z
    .locals 6

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->mMnaServiceAdapterLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->mMnaServiceAdapter:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    monitor-exit v0

    const/4 v0, 0x0

    return v0

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-direct {p0, v1, v2}, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->nativeIsEnabled(J)Z

    move-result v0

    return v0

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public start(ILjava/lang/String;Ljava/util/List;JILjava/lang/String;Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;JI",
            "Ljava/lang/String;",
            "Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;",
            ")V"
        }
    .end annotation

    move-object v12, p0

    iget-object v13, v12, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->mMnaServiceAdapterLock:Ljava/lang/Object;

    monitor-enter v13

    :try_start_0
    iget-wide v2, v12, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->mMnaServiceAdapter:J

    const-wide/16 v0, 0x0

    cmp-long v4, v2, v0

    if-nez v4, :cond_0

    monitor-exit v13

    return-void

    :cond_0
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    move-object/from16 v1, p3

    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, [Ljava/lang/String;

    move-object v1, p0

    move v4, p1

    move-object/from16 v5, p2

    move-wide/from16 v7, p4

    move/from16 v9, p6

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    invoke-direct/range {v1 .. v11}, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->nativeStart(JILjava/lang/String;[Ljava/lang/String;JILjava/lang/String;Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;)V

    monitor-exit v13

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public stop(Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;)V
    .locals 6

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->mMnaServiceAdapterLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-wide v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->mMnaServiceAdapter:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    invoke-direct {p0, v1, v2, p1}, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->nativeStop(JLcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
