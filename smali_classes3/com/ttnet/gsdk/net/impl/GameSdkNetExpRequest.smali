.class public final Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;
.super Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;
.source "GameSdkNetExpRequest.java"


# annotations
.annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/JNINamespace;
    value = "cronet"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "GameSdkNetExpRequest"


# instance fields
.field private final mCallback:Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;

.field private mExecutor:Ljava/util/concurrent/Executor;

.field private mMultiNetAction:I

.field private mNetDetectActions:I

.field private mNetDiagnosisRequestAdapter:J

.field private final mNetDiagnosisRequestAdapterLock:Ljava/lang/Object;

.field private mRequestContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

.field private mRequestType:I

.field private mStarted:Z

.field private mTargets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mTimeoutMs:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/ttnet/gsdk/net/impl/GameSdkContext;Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;Ljava/util/concurrent/Executor;ILjava/util/List;III)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ttnet/gsdk/net/impl/GameSdkContext;",
            "Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;",
            "Ljava/util/concurrent/Executor;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;III)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mNetDiagnosisRequestAdapterLock:Ljava/lang/Object;

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mRequestContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    iput-object p2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mCallback:Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;

    iput-object p3, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mExecutor:Ljava/util/concurrent/Executor;

    iput p4, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mRequestType:I

    iput-object p5, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mTargets:Ljava/util/List;

    iput p6, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mNetDetectActions:I

    iput p7, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mMultiNetAction:I

    iput p8, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mTimeoutMs:I

    return-void
.end method

.method static synthetic access$000(Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mNetDiagnosisRequestAdapterLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$100(Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;)Z
    .locals 0

    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->isDoneLocked()Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;)V
    .locals 0

    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->destroyRequestAdapterLocked()V

    return-void
.end method

.method static synthetic access$300(Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;
    .locals 0

    iget-object p0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mCallback:Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;

    return-object p0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private destroyRequestAdapterLocked()V
    .locals 6

    iget-wide v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mNetDiagnosisRequestAdapter:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequestJni;->get()Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;

    move-result-object v0

    iget-wide v4, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mNetDiagnosisRequestAdapter:J

    invoke-interface {v0, v4, v5, p0}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;->destroy(JLcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;)V

    iput-wide v2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mNetDiagnosisRequestAdapter:J

    return-void
.end method

.method private isDoneLocked()Z
    .locals 5

    iget-boolean v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mStarted:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mNetDiagnosisRequestAdapter:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private onNetExpRequestComplete(Ljava/lang/String;Z)V
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$1;-><init>(Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;ZLjava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->postTaskToExecutor(Ljava/lang/Runnable;)V

    return-void
.end method

.method private postTaskToExecutor(Ljava/lang/Runnable;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mExecutor:Ljava/util/concurrent/Executor;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "NetExpCallback"

    invoke-direct {v0, p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    sget-object v0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->TAG:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "Exception posting task to executor"

    invoke-static {v0, p1, v1}, Lcom/ttnet/gsdk/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 2

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mNetDiagnosisRequestAdapterLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->isDoneLocked()Z

    move-result v1

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mStarted:Z

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->destroyRequestAdapterLocked()V

    monitor-exit v0

    return-void

    :cond_1
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public doExtraCommand(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mNetDiagnosisRequestAdapterLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->isDoneLocked()Z

    move-result v1

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mStarted:Z

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequestJni;->get()Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;

    move-result-object v2

    iget-wide v3, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mNetDiagnosisRequestAdapter:J

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    invoke-interface/range {v2 .. v7}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;->doExtraCommand(JLcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :cond_1
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public start()V
    .locals 11

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mNetDiagnosisRequestAdapterLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mStarted:Z

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequestJni;->get()Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;

    move-result-object v2

    iget-object v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mRequestContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    invoke-virtual {v1}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->getGameSdkContextAdapter()J

    move-result-wide v4

    iget v6, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mRequestType:I

    iget-object v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mTargets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, [Ljava/lang/String;

    iget v8, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mNetDetectActions:I

    iget v9, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mMultiNetAction:I

    iget v10, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mTimeoutMs:I

    move-object v3, p0

    invoke-interface/range {v2 .. v10}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;->createRequestAdapter(Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;JI[Ljava/lang/String;III)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mNetDiagnosisRequestAdapter:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_1

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mStarted:Z

    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequestJni;->get()Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;

    move-result-object v1

    iget-wide v2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;->mNetDiagnosisRequestAdapter:J

    invoke-interface {v1, v2, v3, p0}, Lcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest$Natives;->start(JLcom/ttnet/gsdk/net/impl/GameSdkNetExpRequest;)V

    monitor-exit v0

    return-void

    :cond_1
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Create native net exp request adapter failed."

    invoke-direct {v1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
