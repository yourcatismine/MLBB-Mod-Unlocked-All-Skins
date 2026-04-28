.class public Lorg/chromium/gsdk/mna/CronetMnaServiceImpl;
.super Ljava/lang/Object;
.source "CronetMnaServiceImpl.java"

# interfaces
.implements Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;
    }
.end annotation


# instance fields
.field private mTTNetMnaService:Lcom/ttnet/gsdk/net/impl/GameSdkMnaService;

.field private sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private createMnaService()Z
    .locals 1

    invoke-direct {p0}, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl;->loadCronetKernel()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v0, p0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl;->mTTNetMnaService:Lcom/ttnet/gsdk/net/impl/GameSdkMnaService;

    if-nez v0, :cond_1

    iget-object v0, p0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    invoke-virtual {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->createTTMnaService()Lcom/ttnet/gsdk/net/impl/GameSdkMnaService;

    move-result-object v0

    iput-object v0, p0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl;->mTTNetMnaService:Lcom/ttnet/gsdk/net/impl/GameSdkMnaService;

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private loadCronetKernel()Z
    .locals 2

    iget-object v0, p0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {v1}, Lorg/chromium/gsdk/engine/GameSdkClient;->tryCreateGameSdkContext(Z)V

    invoke-static {}, Lorg/chromium/gsdk/engine/GameSdkClient;->getGameSdkContext()Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    move-result-object v0

    iput-object v0, p0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;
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
.method public isEnabled()Z
    .locals 1

    invoke-direct {p0}, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl;->createMnaService()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v0, p0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl;->mTTNetMnaService:Lcom/ttnet/gsdk/net/impl/GameSdkMnaService;

    invoke-virtual {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkMnaService;->isEnabled()Z

    move-result v0

    return v0
.end method

.method public start(ILjava/lang/String;Ljava/util/List;JILjava/lang/String;Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;JI",
            "Ljava/lang/String;",
            "Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p8

    invoke-direct {p0}, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl;->createMnaService()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    const-string v2, "Mna Not available."

    invoke-interface {v0, v1, v2}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;->onFinished(ZLjava/lang/String;)V

    return-void

    :cond_0
    new-instance v1, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;

    invoke-direct {v1, v0}, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;-><init>(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;)V

    move-object v0, p0

    iget-object v2, v0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl;->mTTNetMnaService:Lcom/ttnet/gsdk/net/impl/GameSdkMnaService;

    invoke-virtual {v1}, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;->GetNativeCallback()Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;

    move-result-object v10

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-wide v6, p4

    move/from16 v8, p6

    move-object/from16 v9, p7

    invoke-virtual/range {v2 .. v10}, Lcom/ttnet/gsdk/net/impl/GameSdkMnaService;->start(ILjava/lang/String;Ljava/util/List;JILjava/lang/String;Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;)V

    return-void
.end method

.method public stop(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;)V
    .locals 2

    invoke-direct {p0}, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl;->createMnaService()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    const-string v1, "Mna Not available."

    invoke-interface {p1, v0, v1}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;->onFinished(ZLjava/lang/String;)V

    return-void

    :cond_0
    new-instance v0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;

    invoke-direct {v0, p1}, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;-><init>(Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/mna/IMnaService$ICallback;)V

    iget-object p1, p0, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl;->mTTNetMnaService:Lcom/ttnet/gsdk/net/impl/GameSdkMnaService;

    invoke-virtual {v0}, Lorg/chromium/gsdk/mna/CronetMnaServiceImpl$CallbackWrapper;->GetNativeCallback()Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/ttnet/gsdk/net/impl/GameSdkMnaService;->stop(Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;)V

    return-void
.end method
