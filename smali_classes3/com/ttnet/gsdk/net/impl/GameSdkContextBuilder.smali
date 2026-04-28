.class public Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;
.super Ljava/lang/Object;
.source "GameSdkContextBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder$LibraryLoader;
    }
.end annotation


# static fields
.field private static final INVALID_THREAD_PRIORITY:I = 0x14

.field private static final TAG:Ljava/lang/String; = "GameSdkContextBuilder"


# instance fields
.field private mAppInfoProvider:Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;

.field private mAppMonitorProvider:Lcom/ttnet/gsdk/net/impl/GameSdkMonitorProvider;

.field private final mApplicationContext:Landroid/content/Context;

.field private mCronetSoPath:Ljava/lang/String;

.field private mGetDomainDefaultJSON:Ljava/lang/String;

.field private mLibraryLoader:Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder$LibraryLoader;

.field private mThreadPriority:I

.field private mVerboseLogEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x14

    iput v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mThreadPriority:I

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mApplicationContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public build()Lcom/ttnet/gsdk/net/impl/GameSdkContext;
    .locals 1

    new-instance v0, Lcom/ttnet/gsdk/net/impl/GameSdkContext;

    invoke-direct {v0, p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContext;-><init>(Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;)V

    return-object v0
.end method

.method public enableVerboseLog()Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mVerboseLogEnabled:Z

    return-object p0
.end method

.method getAppInfoProvider()Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mAppInfoProvider:Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;

    return-object v0
.end method

.method getAppMonitorProvider()Lcom/ttnet/gsdk/net/impl/GameSdkMonitorProvider;
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mAppMonitorProvider:Lcom/ttnet/gsdk/net/impl/GameSdkMonitorProvider;

    return-object v0
.end method

.method getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mApplicationContext:Landroid/content/Context;

    return-object v0
.end method

.method public getCronetSoPath()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mCronetSoPath:Ljava/lang/String;

    return-object v0
.end method

.method public getGetDomainDefaultJSON()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mGetDomainDefaultJSON:Ljava/lang/String;

    return-object v0
.end method

.method libraryLoader()Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder$LibraryLoader;
    .locals 1

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mLibraryLoader:Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder$LibraryLoader;

    return-object v0
.end method

.method public setAppInfoProvider(Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;)Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;
    .locals 0

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mAppInfoProvider:Lcom/ttnet/gsdk/net/impl/GameSdkAppInfoProvider;

    return-object p0
.end method

.method public setAppMonitorProvider(Lcom/ttnet/gsdk/net/impl/GameSdkMonitorProvider;)Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;
    .locals 0

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mAppMonitorProvider:Lcom/ttnet/gsdk/net/impl/GameSdkMonitorProvider;

    return-object p0
.end method

.method public setCronetSoPath(Ljava/lang/String;)Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;
    .locals 0

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mCronetSoPath:Ljava/lang/String;

    return-object p0
.end method

.method public setGetDomainDefaultJSON(Ljava/lang/String;)Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;
    .locals 0

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mGetDomainDefaultJSON:Ljava/lang/String;

    return-object p0
.end method

.method public setLibraryLoader(Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder$LibraryLoader;)Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;
    .locals 0

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mLibraryLoader:Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder$LibraryLoader;

    return-object p0
.end method

.method public setThreadPriority(I)Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;
    .locals 1

    const/16 v0, 0x13

    if-gt p1, v0, :cond_0

    const/16 v0, -0x14

    if-lt p1, v0, :cond_0

    iput p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mThreadPriority:I

    return-object p0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Thread priority invalid"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method threadPriority(I)I
    .locals 2

    iget v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mThreadPriority:I

    const/16 v1, 0x14

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    return p1
.end method

.method verboseLogEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->mVerboseLogEnabled:Z

    return v0
.end method
