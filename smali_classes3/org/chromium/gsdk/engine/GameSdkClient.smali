.class public Lorg/chromium/gsdk/engine/GameSdkClient;
.super Ljava/lang/Object;
.source "GameSdkClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/chromium/gsdk/engine/GameSdkClient$ICronetBootFailureChecker;
    }
.end annotation


# static fields
.field public static final GAME_SDK_NOT_INITIALIZED:Ljava/lang/String; = "GameSdkContext has not been initialized."

.field public static final TAG:Ljava/lang/String; = "GameSdkClient"

.field private static sAppInfoProvider:Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;

.field private static sCronetBootFailureChecker:Lorg/chromium/gsdk/engine/GameSdkClient$ICronetBootFailureChecker;

.field private static sGameSdkAdapter:Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

.field private static volatile sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

.field private static sGameSdkIniting:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lorg/chromium/gsdk/engine/GameSdkClient$1;

    invoke-direct {v0}, Lorg/chromium/gsdk/engine/GameSdkClient$1;-><init>()V

    sput-object v0, Lorg/chromium/gsdk/engine/GameSdkClient;->sAppInfoProvider:Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;
    .locals 1

    sget-object v0, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkAdapter:Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    return-object v0
.end method

.method public static getGameSdkContext()Lcom/ttnet/gsdk/net/impl/GameSdkContext;
    .locals 2

    sget-object v0, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    if-eqz v0, :cond_0

    sget-object v0, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Cronet engine is null."

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static reportNetDiagnosisUserLog(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    sget-object v0, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    if-eqz v0, :cond_0

    sget-object v0, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    invoke-virtual {v0, p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;->reportNetDiagnosisUserLog(Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "GameSdkContext has not been initialized."

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setCronetBootFailureChecker(Lorg/chromium/gsdk/engine/GameSdkClient$ICronetBootFailureChecker;)V
    .locals 0

    sput-object p0, Lorg/chromium/gsdk/engine/GameSdkClient;->sCronetBootFailureChecker:Lorg/chromium/gsdk/engine/GameSdkClient$ICronetBootFailureChecker;

    return-void
.end method

.method public static setGameSdkAdapter(Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;)V
    .locals 0

    sput-object p0, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkAdapter:Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    return-void
.end method

.method public static tryCreateGameSdkContext(Z)V
    .locals 3

    sget-object v0, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    if-nez v0, :cond_8

    const-class v0, Lorg/chromium/gsdk/engine/GameSdkClient;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    if-nez v1, :cond_7

    if-nez p0, :cond_1

    sget-object p0, Lorg/chromium/gsdk/engine/GameSdkClient;->sCronetBootFailureChecker:Lorg/chromium/gsdk/engine/GameSdkClient$ICronetBootFailureChecker;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lorg/chromium/gsdk/engine/GameSdkClient$ICronetBootFailureChecker;->isCronetBootFailureExpected()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, "GameSdkClient"

    const-string v1, "isCronetBootFailureExpected return false."

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v1, "isCronetBootFailureExpected return false."

    invoke-direct {p0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    sget-object p0, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkAdapter:Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    if-eqz p0, :cond_6

    const-string p0, "GameSdkClient"

    const-string v1, "GameSdkClient tryCreateGameSdkContext"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;

    sget-object v1, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkAdapter:Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;-><init>(Landroid/content/Context;)V

    sget-object v1, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkAdapter:Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->enableVerboseLog()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->enableVerboseLog()Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;

    :cond_2
    sget-object v1, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkAdapter:Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getNetworkThreadPriority()I

    move-result v1

    const/16 v2, -0x14

    if-lt v1, v2, :cond_3

    const/16 v2, 0x13

    if-gt v1, v2, :cond_3

    invoke-virtual {p0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->setThreadPriority(I)Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;

    :cond_3
    sget-object v1, Lorg/chromium/gsdk/engine/GameSdkClient;->sAppInfoProvider:Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;

    invoke-virtual {p0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->setAppInfoProvider(Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;)Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;

    new-instance v1, Lorg/chromium/gsdk/engine/GameSdkClient$2;

    invoke-direct {v1}, Lorg/chromium/gsdk/engine/GameSdkClient$2;-><init>()V

    invoke-virtual {p0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->setAppMonitorProvider(Lcom/ttnet/gsdk/net/impl/GameSdkMonitorProvider;)Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;

    sget-object v1, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkAdapter:Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    invoke-virtual {v1}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->getDomainDefaultJson()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {p0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->setGetDomainDefaultJSON(Ljava/lang/String;)Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;

    :cond_4
    invoke-virtual {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->build()Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    move-result-object p0

    sput-object p0, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    sget-object p0, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkAdapter:Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    invoke-virtual {p0}, Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;->enableLogDebug()Z

    move-result p0

    if-eqz p0, :cond_5

    const/4 p0, 0x2

    invoke-static {p0}, Lcom/ttnet/gsdk/org/chromium/base/Logger;->setLogLevel(I)V

    goto :goto_1

    :cond_5
    const/4 p0, 0x4

    invoke-static {p0}, Lcom/ttnet/gsdk/org/chromium/base/Logger;->setLogLevel(I)V

    goto :goto_1

    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v1, "GameSdkAdpater is null"

    invoke-direct {p0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    :goto_1
    monitor-exit v0

    goto :goto_2

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_8
    :goto_2
    return-void
.end method

.method public static tryInitGameSdk(Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;)Z
    .locals 2

    sget-object v0, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkContext:Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    sget-boolean v0, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkIniting:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkIniting:Z

    sput-object p0, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkAdapter:Lorg/chromium/gsdk/engine/GameSdkAbsAdapter;

    :try_start_0
    invoke-static {v0}, Lorg/chromium/gsdk/engine/GameSdkClient;->tryCreateGameSdkContext(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sput-boolean v1, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkIniting:Z

    return v0

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    const-string p0, "GameSdkClient"

    const-string v0, "TTNet init failed, cronet engine is null."

    invoke-static {p0, v0}, Lcom/ttnet/gsdk/org/chromium/base/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    sput-boolean v1, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkIniting:Z

    return v1

    :catchall_1
    move-exception p0

    sput-boolean v1, Lorg/chromium/gsdk/engine/GameSdkClient;->sGameSdkIniting:Z

    throw p0

    :cond_1
    :goto_0
    return v1
.end method
