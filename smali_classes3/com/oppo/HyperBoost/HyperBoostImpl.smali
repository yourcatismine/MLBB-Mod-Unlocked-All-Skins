.class public Lcom/oppo/HyperBoost/HyperBoostImpl;
.super Ljava/lang/Object;
.source "HyperBoostImpl.java"


# static fields
.field private static mGameObjectName:Ljava/lang/String;

.field private static mTemperatureFunctionName:Ljava/lang/String;

.field private static minitFunctionName:Ljava/lang/String;

.field private static volatile sInstance:Lcom/oppo/HyperBoost/HyperBoostImpl;


# instance fields
.field private TAG:Ljava/lang/String;

.field private hyperBoostUnit:Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

.field public isDebug:Z

.field private final mHyperBoostCallBack:Lcom/oplus/ocs/hyperboost/HyperBoostCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "HyperBoostImpl"

    iput-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->TAG:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->isDebug:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->hyperBoostUnit:Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    new-instance v0, Lcom/oppo/HyperBoost/HyperBoostImpl$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/oppo/HyperBoost/HyperBoostImpl$$ExternalSyntheticLambda0;-><init>(Lcom/oppo/HyperBoost/HyperBoostImpl;)V

    iput-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->mHyperBoostCallBack:Lcom/oplus/ocs/hyperboost/HyperBoostCallback;

    return-void
.end method

.method static synthetic access$000(Lcom/oppo/HyperBoost/HyperBoostImpl;)Lcom/oplus/ocs/hyperboost/HyperBoostCallback;
    .locals 0

    iget-object p0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->mHyperBoostCallBack:Lcom/oplus/ocs/hyperboost/HyperBoostCallback;

    return-object p0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/oppo/HyperBoost/HyperBoostImpl;->mGameObjectName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/oppo/HyperBoost/HyperBoostImpl;->minitFunctionName:Ljava/lang/String;

    return-object v0
.end method

.method public static getInstance()Lcom/oppo/HyperBoost/HyperBoostImpl;
    .locals 2

    sget-object v0, Lcom/oppo/HyperBoost/HyperBoostImpl;->sInstance:Lcom/oppo/HyperBoost/HyperBoostImpl;

    if-nez v0, :cond_1

    const-class v0, Lcom/oppo/HyperBoost/HyperBoostImpl;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/oppo/HyperBoost/HyperBoostImpl;->sInstance:Lcom/oppo/HyperBoost/HyperBoostImpl;

    if-nez v1, :cond_0

    new-instance v1, Lcom/oppo/HyperBoost/HyperBoostImpl;

    invoke-direct {v1}, Lcom/oppo/HyperBoost/HyperBoostImpl;-><init>()V

    sput-object v1, Lcom/oppo/HyperBoost/HyperBoostImpl;->sInstance:Lcom/oppo/HyperBoost/HyperBoostImpl;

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
    sget-object v0, Lcom/oppo/HyperBoost/HyperBoostImpl;->sInstance:Lcom/oppo/HyperBoost/HyperBoostImpl;

    return-object v0
.end method


# virtual methods
.method public gameActionBind(IZ)Z
    .locals 2

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->hyperBoostUnit:Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    invoke-virtual {v0, p1, p2}, Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;->gameActionBind(IZ)Z

    move-result p1

    iget-boolean p2, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->isDebug:Z

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "gameActionBind: ---->"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return p1
.end method

.method public gameActionBurst(II)Z
    .locals 2

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->hyperBoostUnit:Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    invoke-virtual {v0, p1, p2}, Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;->gameActionBurst(II)Z

    move-result p1

    iget-boolean p2, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->isDebug:Z

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "gameActionBurst: ---->"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return p1
.end method

.method public gameActionDdr(II)Z
    .locals 2

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->hyperBoostUnit:Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    invoke-virtual {v0, p1, p2}, Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;->gameActionDdr(II)Z

    move-result p1

    iget-boolean p2, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->isDebug:Z

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "gameActionDdr: ---->"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return p1
.end method

.method public gameActionEnd()Z
    .locals 4

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->hyperBoostUnit:Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    invoke-virtual {v0}, Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;->gameActionEnd()Z

    move-result v0

    iget-boolean v1, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->isDebug:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "gameActionEnd: ---->"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v0
.end method

.method public gameActionGpu(II)Z
    .locals 2

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->hyperBoostUnit:Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    invoke-virtual {v0, p1, p2}, Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;->gameActionGpu(II)Z

    move-result p1

    iget-boolean p2, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->isDebug:Z

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "gameActionGpu: ---->"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return p1
.end method

.method public gameActionLoading(II)Z
    .locals 2

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->hyperBoostUnit:Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    invoke-virtual {v0, p1, p2}, Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;->gameActionLoading(II)Z

    move-result p1

    iget-boolean p2, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->isDebug:Z

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "gameActionLoading: ---->"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return p1
.end method

.method public gameBootCompleted()Z
    .locals 4

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->hyperBoostUnit:Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    invoke-virtual {v0}, Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;->gameBootCompleted()Z

    move-result v0

    iget-boolean v1, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->isDebug:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "gameBootCompleted: ---->"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v0
.end method

.method public gameSceneEnd()Z
    .locals 4

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->hyperBoostUnit:Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    invoke-virtual {v0}, Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;->gameSceneEnd()Z

    move-result v0

    iget-boolean v1, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->isDebug:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "gameSceneEnd: ---->"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v0
.end method

.method public gameSceneStart()Z
    .locals 4

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->hyperBoostUnit:Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    invoke-virtual {v0}, Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;->gameSceneStart()Z

    move-result v0

    iget-boolean v1, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->isDebug:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "gameSceneStart: ---->"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v0
.end method

.method public getHyperBoostVersion()I
    .locals 4

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->hyperBoostUnit:Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    invoke-virtual {v0}, Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;->getVersion()I

    move-result v0

    iget-boolean v1, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->isDebug:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getHyperBoostVersion: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return v0
.end method

.method public init(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    iget-boolean v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->isDebug:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " ,init gameObjectName:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ,mVAPTFunctionName:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sput-object p2, Lcom/oppo/HyperBoost/HyperBoostImpl;->mGameObjectName:Ljava/lang/String;

    sput-object p3, Lcom/oppo/HyperBoost/HyperBoostImpl;->minitFunctionName:Ljava/lang/String;

    sput-object p4, Lcom/oppo/HyperBoost/HyperBoostImpl;->mTemperatureFunctionName:Ljava/lang/String;

    invoke-static {p1}, Lcom/oplus/ocs/hyperboost/HyperBoostUnit;->getHyperBoostClient(Landroid/content/Context;)Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    move-result-object p2

    iput-object p2, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->hyperBoostUnit:Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    invoke-static {p1}, Lcom/oplus/ocs/hyperboost/HyperBoostUnit;->getHyperBoostClient(Landroid/content/Context;)Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    move-result-object p2

    new-instance p3, Lcom/oppo/HyperBoost/HyperBoostImpl$1;

    invoke-direct {p3, p0, p1}, Lcom/oppo/HyperBoost/HyperBoostImpl$1;-><init>(Lcom/oppo/HyperBoost/HyperBoostImpl;Landroid/app/Activity;)V

    invoke-virtual {p2, p3}, Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;->addOnConnectionSucceedListener(Lcom/oplus/ocs/base/common/api/OnConnectionSucceedListener;)Lcom/oplus/ocs/base/common/api/OplusApi;

    invoke-static {p1}, Lcom/oplus/ocs/hyperboost/HyperBoostUnit;->getHyperBoostClient(Landroid/content/Context;)Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    move-result-object p1

    new-instance p2, Lcom/oppo/HyperBoost/HyperBoostImpl$2;

    invoke-direct {p2, p0}, Lcom/oppo/HyperBoost/HyperBoostImpl$2;-><init>(Lcom/oppo/HyperBoost/HyperBoostImpl;)V

    invoke-virtual {p1, p2}, Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;->addOnConnectionFailedListener(Lcom/oplus/ocs/base/common/api/OnConnectionFailedListener;)Lcom/oplus/ocs/base/common/api/OplusApi;

    return-void
.end method

.method synthetic lambda$new$0$com-oppo-HyperBoost-HyperBoostImpl(Ljava/lang/String;)V
    .locals 3

    iget-boolean v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->isDebug:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "receive ret from device: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-object v0, Lcom/oppo/HyperBoost/HyperBoostImpl;->mGameObjectName:Ljava/lang/String;

    sget-object v1, Lcom/oppo/HyperBoost/HyperBoostImpl;->mTemperatureFunctionName:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public specificAction(Ljava/lang/String;)Z
    .locals 3

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->hyperBoostUnit:Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;

    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/oplus/ocs/hyperboost/HyperBoostUnitClient;->specificAction(Ljava/lang/String;)Z

    move-result p1

    iget-boolean v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->isDebug:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/oppo/HyperBoost/HyperBoostImpl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "specificAction: ---->"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return p1
.end method
