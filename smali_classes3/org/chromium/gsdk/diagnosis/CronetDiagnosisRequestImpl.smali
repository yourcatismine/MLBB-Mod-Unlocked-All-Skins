.class public Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;
.super Ljava/lang/Object;
.source "CronetDiagnosisRequestImpl.java"

# interfaces
.implements Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl$CallbackImpl;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "CronetDiagnosisRequestImpl"

.field private static sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;


# instance fields
.field private mCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest$Callback;

.field private mCronetCallback:Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl$CallbackImpl;

.field private mRequest:Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest$Callback;ILjava/util/List;III)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest$Callback;",
            "I",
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

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->mRequest:Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;

    new-instance v1, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl$CallbackImpl;

    invoke-direct {v1, p0}, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl$CallbackImpl;-><init>(Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;)V

    iput-object v1, p0, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->mCronetCallback:Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl$CallbackImpl;

    iput-object p1, p0, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->mCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest$Callback;

    sget-object p1, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    if-nez p1, :cond_0

    invoke-direct {p0}, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->getGameSdkContext()Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    move-result-object p1

    sput-object p1, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    :cond_0
    sget-object p1, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    if-eqz p1, :cond_2

    if-eqz p1, :cond_1

    iget-object v1, p0, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->mCronetCallback:Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl$CallbackImpl;

    invoke-virtual {p1, v1, v0}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->newNetDiagnosisRequestBuilder(Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;Ljava/util/concurrent/Executor;)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;->setRequestType(I)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;->setTargets(Ljava/util/List;)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;

    move-result-object p2

    invoke-virtual {p2, p4}, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;->setNetDetectType(I)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;

    move-result-object p2

    invoke-virtual {p2, p5}, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;->setMultiNetAction(I)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;

    move-result-object p2

    invoke-virtual {p2, p6}, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;->setTimeout(I)Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;

    invoke-virtual {p1}, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Builder;->build()Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;

    move-result-object p1

    iput-object p1, p0, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->mRequest:Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;

    :cond_1
    return-void

    :cond_2
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "Can not get cronet engine."

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;)Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest$Callback;
    .locals 0

    iget-object p0, p0, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->mCallback:Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest$Callback;

    return-object p0
.end method

.method private getGameSdkContext()Lcom/ttnet/gsdk/net/impl/GameSdkContext;
    .locals 2

    sget-object v0, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->TAG:Ljava/lang/String;

    const-string v1, "Init cronet engine"

    invoke-static {v0, v1}, Lcom/ttnet/gsdk/org/chromium/base/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    :try_start_0
    invoke-static {v0}, Lorg/chromium/gsdk/engine/GameSdkClient;->tryCreateGameSdkContext(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    sget-object v0, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->TAG:Ljava/lang/String;

    const-string v1, "TTNet init failed, cronet engine is null."

    invoke-static {v0, v1}, Lcom/ttnet/gsdk/org/chromium/base/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->getGameSdkContext()Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public cancel()V
    .locals 1

    iget-object v0, p0, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->mRequest:Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;->cancel()V

    :cond_0
    return-void
.end method

.method public doExtraCommand(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->mRequest:Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;->doExtraCommand(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public start()V
    .locals 1

    iget-object v0, p0, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->mRequest:Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;->start()V

    :cond_0
    return-void
.end method
