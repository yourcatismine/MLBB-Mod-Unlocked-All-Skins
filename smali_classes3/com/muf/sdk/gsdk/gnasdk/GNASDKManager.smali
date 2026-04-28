.class public final Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;
.super Ljava/lang/Object;
.source "GNASDKManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "GNASDKManager"

.field private static volatile sInstance:Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;


# instance fields
.field private mDiagnosisRequest:Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;

.field private mIsMonitoring:Z

.field private mIsSandbox:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mIsSandbox:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mDiagnosisRequest:Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;

    iput-boolean v0, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mIsMonitoring:Z

    return-void
.end method

.method public static getInstance()Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;
    .locals 2

    sget-object v0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->sInstance:Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    if-nez v0, :cond_1

    const-class v0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->sInstance:Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    if-nez v1, :cond_0

    new-instance v1, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    invoke-direct {v1}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;-><init>()V

    sput-object v1, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->sInstance:Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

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
    sget-object v0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->sInstance:Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;

    return-object v0
.end method


# virtual methods
.method public cancelNetDiagnosisRequest()V
    .locals 2

    iget-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mDiagnosisRequest:Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->isSandbox()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->TAG:Ljava/lang/String;

    const-string v1, "cancelTTNetDiagnosisRequest, mDiagnosisRequest is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    invoke-interface {v0}, Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;->cancel()V

    return-void
.end method

.method public createNetDiagnosisRequest(Ljava/util/HashMap;)Z
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const-string/jumbo v0, "timeout"

    const-string v1, "multiNetAction"

    const-string v2, "netDetectType"

    const-string/jumbo v3, "targets"

    const-string/jumbo v4, "target"

    const-string v5, "reqType"

    const/4 v6, 0x0

    :try_start_0
    invoke-virtual {p1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    const/4 v8, 0x1

    if-eqz v7, :cond_0

    invoke-virtual {p1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_0

    :cond_0
    const/4 v5, 0x1

    :goto_0
    invoke-virtual {p1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v9, ""

    if-eqz v7, :cond_1

    :try_start_1
    invoke-virtual {p1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v4, v9

    :goto_1
    invoke-virtual {p1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_2

    invoke-virtual {p1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Ljava/lang/String;

    :cond_2
    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_2

    :cond_3
    const/4 v2, 0x1

    :goto_2
    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    goto :goto_4

    :cond_5
    const/16 p1, 0x2710

    :goto_4
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "\\|"

    invoke-virtual {v9, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v5, v0, v2, p1}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisService;->createRequest(ILjava/util/List;II)Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;

    move-result-object p1

    iput-object p1, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mDiagnosisRequest:Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;

    goto :goto_5

    :cond_6
    if-eqz v1, :cond_7

    invoke-static {v5, v4, v2, v1, p1}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisService;->createRequest(ILjava/lang/String;III)Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;

    move-result-object p1

    iput-object p1, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mDiagnosisRequest:Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;

    goto :goto_5

    :cond_7
    invoke-static {v5, v4, v2, p1}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisService;->createRequest(ILjava/lang/String;II)Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;

    move-result-object p1

    iput-object p1, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mDiagnosisRequest:Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_5
    const/4 v6, 0x1

    goto :goto_6

    :catchall_0
    move-exception p1

    iget-boolean v0, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mIsSandbox:Z

    if-eqz v0, :cond_8

    sget-object v0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CreateRequest, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8
    :goto_6
    return v6
.end method

.method public doDiagnosisDuringGaming(Ljava/lang/String;)V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mIsMonitoring:Z

    if-nez v0, :cond_0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-void

    :cond_0
    :try_start_1
    invoke-static {}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTGameDiagnosisService;->inst()Lcom/bytedance/gsdk/ttnet/diagnosis/TTGameDiagnosisService;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTGameDiagnosisService;->doDiagnosisDuringGaming(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    iget-boolean v0, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mIsSandbox:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "doDiagnosisDuringGaming, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method public doExtraCommandNetDiagnosisRequest(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mDiagnosisRequest:Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->isSandbox()Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->TAG:Ljava/lang/String;

    const-string p2, "doExtraCommandNetDiagnosisRequest, mDiagnosisRequest is null"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    invoke-interface {v0, p1, p2}, Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;->doExtraCommand(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public init(Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;)V
    .locals 0

    invoke-static {p1}, Lorg/chromium/gsdk/engine/GameSdkClient;->tryInitGameSdk(Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;)Z

    return-void
.end method

.method public isSandbox()Z
    .locals 1

    iget-boolean v0, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mIsSandbox:Z

    return v0
.end method

.method public monitorBegin(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mIsMonitoring:Z

    if-eqz v0, :cond_1

    iget-boolean p1, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mIsSandbox:Z

    if-eqz p1, :cond_0

    sget-object p1, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->TAG:Ljava/lang/String;

    const-string p2, "monitorBegin, is monitoring..."

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-void

    :cond_1
    :try_start_1
    invoke-static {}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTGameDiagnosisService;->inst()Lcom/bytedance/gsdk/ttnet/diagnosis/TTGameDiagnosisService;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTGameDiagnosisService;->monitorBegin(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mIsMonitoring:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    iget-boolean p2, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mIsSandbox:Z

    if-eqz p2, :cond_2

    sget-object p2, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "monitorBegin, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method public monitorEnd(Ljava/lang/String;)V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mIsMonitoring:Z

    if-nez v0, :cond_0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-void

    :cond_0
    :try_start_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTGameDiagnosisService;->inst()Lcom/bytedance/gsdk/ttnet/diagnosis/TTGameDiagnosisService;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTGameDiagnosisService;->monitorEnd()V

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTGameDiagnosisService;->inst()Lcom/bytedance/gsdk/ttnet/diagnosis/TTGameDiagnosisService;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTGameDiagnosisService;->monitorEnd(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    iget-boolean v0, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mIsSandbox:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "monitorEnd, Throwable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mIsMonitoring:Z

    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method public reportUserLog(Ljava/lang/String;)V
    .locals 0

    invoke-static {p1}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisService;->reportUserLog(Ljava/lang/String;)V

    return-void
.end method

.method public setSandbox(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mIsSandbox:Z

    return-void
.end method

.method public setUserExtraInfo(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mDiagnosisRequest:Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->isSandbox()Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->TAG:Ljava/lang/String;

    const-string/jumbo v0, "setUserExtraInfo, mDiagnosisRequest is null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    invoke-interface {v0, p1}, Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;->setUserExtraInfo(Ljava/lang/String;)V

    return-void
.end method

.method public startNetDiagnosisRequest(Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisCallback;)V
    .locals 1

    iget-object v0, p0, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->mDiagnosisRequest:Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->isSandbox()Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lcom/muf/sdk/gsdk/gnasdk/GNASDKManager;->TAG:Ljava/lang/String;

    const-string/jumbo v0, "startTTNetDiagnosisRequest, mDiagnosisRequest is null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void

    :cond_1
    invoke-interface {v0, p1}, Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;->start(Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisCallback;)V

    return-void
.end method
