.class public Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;
.super Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;
.source "GameSdkDiagnosisRequestBuilderImpl.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "GameSdkDiagnosisRequestBuilderImpl"


# instance fields
.field private final mCallback:Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

.field private mMultiNetAction:I

.field private mNetDetectType:I

.field private mReqType:I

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

.method constructor <init>(Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;Ljava/util/concurrent/Executor;Lcom/ttnet/gsdk/net/impl/GameSdkContext;)V
    .locals 0

    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;-><init>()V

    iput-object p3, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mCallback:Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;

    iput-object p2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mExecutor:Ljava/util/concurrent/Executor;

    return-void
.end method


# virtual methods
.method public build()Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;
    .locals 8

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    iget-object v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mCallback:Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;

    iget-object v2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mExecutor:Ljava/util/concurrent/Executor;

    iget v3, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mReqType:I

    iget-object v4, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mTargets:Ljava/util/List;

    iget v5, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mNetDetectType:I

    iget v6, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mMultiNetAction:I

    iget v7, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mTimeoutMs:I

    invoke-virtual/range {v0 .. v7}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->createNetDiagnosisRequest(Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;Ljava/util/concurrent/Executor;ILjava/util/List;III)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;

    move-result-object v0

    return-object v0
.end method

.method public setMultiNetAction(I)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;
    .locals 0

    iput p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mMultiNetAction:I

    return-object p0
.end method

.method public setNetDetectType(I)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;
    .locals 0

    iput p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mNetDetectType:I

    return-object p0
.end method

.method public setRequestType(I)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;
    .locals 0

    iput p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mReqType:I

    return-object p0
.end method

.method public setTargets(Ljava/util/List;)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;"
        }
    .end annotation

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mTargets:Ljava/util/List;

    return-object p0
.end method

.method public setTimeout(I)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;
    .locals 0

    iput p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequestBuilderImpl;->mTimeoutMs:I

    return-object p0
.end method
