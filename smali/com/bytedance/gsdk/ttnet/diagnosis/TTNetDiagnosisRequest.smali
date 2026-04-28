.class Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;
.super Ljava/lang/Object;
.source "TTNetDiagnosisRequest.java"

# interfaces
.implements Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisRequest;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest$CallbackImpl;
    }
.end annotation


# static fields
.field private static final CRONET_DIAGNOSIS_REQUEST_IMPL_CLASS:Ljava/lang/String; = "org.chromium.gsdk.diagnosis.CronetDiagnosisRequestImpl"

.field private static final TAG:Ljava/lang/String; = "TTNetDiagnosisRequest"


# instance fields
.field private mCallback:Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisCallback;

.field private mCanceled:Z

.field private mCronetDiagnosisRequest:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest;

.field private mCronetDiagnosisRequestCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest$Callback;

.field private mExtraInfo:Ljava/lang/String;

.field private mMultiNetAction:I

.field private mNetDetectType:I

.field private mReqType:I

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

.method public constructor <init>(ILjava/util/List;III)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;III)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest$CallbackImpl;

    invoke-direct {v0, p0}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest$CallbackImpl;-><init>(Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;)V

    iput-object v0, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mCronetDiagnosisRequestCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest$Callback;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mStarted:Z

    iput-boolean v0, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mCanceled:Z

    iput p1, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mReqType:I

    iput-object p2, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mTargets:Ljava/util/List;

    iput p3, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mNetDetectType:I

    iput p4, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mMultiNetAction:I

    iput p5, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mTimeoutMs:I

    invoke-direct {p0}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->tryResolveCronetDiagnosisRequest()V

    return-void
.end method

.method static synthetic access$000(Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;)Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisCallback;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mCallback:Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisCallback;

    return-object p0
.end method

.method private checkClass(Ljava/lang/String;)Ljava/lang/Class;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    :try_start_0
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private tryResolveCronetDiagnosisRequest()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mCronetDiagnosisRequest:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest;

    if-nez v0, :cond_1

    const-string v0, "org.chromium.gsdk.diagnosis.CronetDiagnosisRequestImpl"

    invoke-direct {p0, v0}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->checkClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x6

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest$Callback;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-class v3, Ljava/util/List;

    const/4 v6, 0x2

    aput-object v3, v2, v6

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x3

    aput-object v3, v2, v7

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x4

    aput-object v3, v2, v8

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x5

    aput-object v3, v2, v9

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mCronetDiagnosisRequestCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest$Callback;

    aput-object v2, v1, v4

    iget v2, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mReqType:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v5

    iget-object v2, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mTargets:Ljava/util/List;

    aput-object v2, v1, v6

    iget v2, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mNetDetectType:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v7

    iget v2, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mMultiNetAction:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v8

    iget v2, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mTimeoutMs:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v9

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest;

    iput-object v0, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mCronetDiagnosisRequest:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/ClassNotFoundException;

    const-string v1, "org.chromium.gsdk.diagnosis.CronetDiagnosisRequestImpl class not found"

    invoke-direct {v0, v1}, Ljava/lang/ClassNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mStarted:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mCanceled:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mCronetDiagnosisRequest:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest;

    invoke-interface {v0}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest;->cancel()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mCanceled:Z

    monitor-exit p0

    return-void

    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public doExtraCommand(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mStarted:Z

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mCronetDiagnosisRequest:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest;

    invoke-interface {v0, p1, p2}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest;->doExtraCommand(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public setUserExtraInfo(Ljava/lang/String;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iput-object p1, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mExtraInfo:Ljava/lang/String;

    const-string v0, "extra_info"

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->doExtraCommand(Ljava/lang/String;Ljava/lang/String;)V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public start(Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisCallback;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mStarted:Z

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mCallback:Lcom/bytedance/gsdk/ttnet/diagnosis/IDiagnosisCallback;

    iget-object p1, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mCronetDiagnosisRequest:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest;

    invoke-interface {p1}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest;->start()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mStarted:Z

    iget-object p1, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mExtraInfo:Ljava/lang/String;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "extra_info"

    iget-object v0, p0, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->mExtraInfo:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lcom/bytedance/gsdk/ttnet/diagnosis/TTNetDiagnosisRequest;->doExtraCommand(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
