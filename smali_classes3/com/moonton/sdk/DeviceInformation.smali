.class public Lcom/moonton/sdk/DeviceInformation;
.super Ljava/lang/Object;
.source "DeviceInformation.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "DeviceInformation"

.field private static mBuildAll:Z

.field private static mDeviceParameters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mIsInited:Z

.field private static mOtherParameters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mRunnableThread:Lcom/moonton/sdk/RunnableThread;

.field public static mStaticContext:Landroid/app/Activity;

.field private static volatile mStrAllParameters:Ljava/lang/String;

.field private static mThreadLock:Ljava/util/concurrent/locks/ReentrantLock;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/moonton/sdk/DeviceInformation;->mOtherParameters:Ljava/util/Map;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/moonton/sdk/DeviceInformation;->mIsInited:Z

    const/4 v0, 0x1

    sput-boolean v0, Lcom/moonton/sdk/DeviceInformation;->mBuildAll:Z

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/moonton/sdk/DeviceInformation;->mThreadLock:Ljava/util/concurrent/locks/ReentrantLock;

    const-string v0, ""

    sput-object v0, Lcom/moonton/sdk/DeviceInformation;->mStrAllParameters:Ljava/lang/String;

    const/4 v0, 0x0

    sput-object v0, Lcom/moonton/sdk/DeviceInformation;->mRunnableThread:Lcom/moonton/sdk/RunnableThread;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static BuildAllParameters(Ljava/util/Map;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/moonton/sdk/DeviceInformation;->mDeviceParameters:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    if-nez v1, :cond_0

    :try_start_0
    const-string v3, "&"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "="

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    goto :goto_0

    :catchall_0
    move-exception v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "BuildAllParameters, Throwable: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "DeviceInformation"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    const-string p0, ""

    :goto_1
    return-object p0
.end method

.method public static FatchWifiStateInfo(Landroid/content/Context;)V
    .locals 2

    invoke-static {p0}, Lcom/moba/unityplugin/device/DeviceUtil;->reloadNonPlayIds(Landroid/content/Context;)V

    :try_start_0
    sget-object p0, Lcom/moonton/sdk/DeviceInformation;->mOtherParameters:Ljava/util/Map;

    const-string v0, "mac_md5"

    sget-object v1, Lcom/moba/unityplugin/device/DeviceUtil;->macShortMd5:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lcom/moonton/sdk/DeviceInformation;->mOtherParameters:Ljava/util/Map;

    const-string v0, "android_id"

    sget-object v1, Lcom/moba/unityplugin/device/DeviceUtil;->androidId:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FatchWifiStateInfo, Throwable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DeviceInformation"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    invoke-static {}, Lcom/moonton/sdk/DeviceInformation;->FillOtherParameters()V

    return-void
.end method

.method private static FillOtherParameters()V
    .locals 5

    const-string v0, "DeviceInformation"

    sget-object v1, Lcom/moonton/sdk/DeviceInformation;->mThreadLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    sget-object v1, Lcom/moonton/sdk/DeviceInformation;->mDeviceParameters:Ljava/util/Map;

    if-eqz v1, :cond_1

    :try_start_0
    sget-object v1, Lcom/moonton/sdk/DeviceInformation;->mOtherParameters:Ljava/util/Map;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v4, Lcom/moonton/sdk/DeviceInformation;->mDeviceParameters:Ljava/util/Map;

    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    :try_start_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "FillOtherParameters, Throwable 1: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "FillOtherParameters, Throwable 2: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    sget-boolean v0, Lcom/moonton/sdk/DeviceInformation;->mBuildAll:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/moonton/sdk/DeviceInformation;->mDeviceParameters:Ljava/util/Map;

    invoke-static {v0}, Lcom/moonton/sdk/DeviceInformation;->BuildAllParameters(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moonton/sdk/DeviceInformation;->mStrAllParameters:Ljava/lang/String;

    :cond_1
    sget-object v0, Lcom/moonton/sdk/DeviceInformation;->mThreadLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void
.end method

.method public static GetParams(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    sget-boolean v0, Lcom/moonton/sdk/DeviceInformation;->mIsInited:Z

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const-string v0, "DeviceInformation"

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    sget-object v2, Lcom/moonton/sdk/DeviceInformation;->mThreadLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    sget-object v2, Lcom/moonton/sdk/DeviceInformation;->mDeviceParameters:Ljava/util/Map;

    if-eqz v2, :cond_2

    :try_start_0
    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    move-object v1, p0

    goto :goto_0

    :catchall_0
    move-exception p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "GetParams, Throwable: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    sget-object p0, Lcom/moonton/sdk/DeviceInformation;->mThreadLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v1

    :cond_3
    :goto_1
    const-string p0, "GetParams, param must not be nil or empty"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public static Init(Landroid/content/Context;Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/moonton/sdk/DeviceInformation;->Init(Landroid/content/Context;Landroid/app/Activity;Z)V

    return-void
.end method

.method public static Init(Landroid/content/Context;Landroid/app/Activity;Z)V
    .locals 2

    sget-boolean v0, Lcom/moonton/sdk/DeviceInformation;->mIsInited:Z

    const/4 v1, 0x1

    if-ne v1, v0, :cond_0

    return-void

    :cond_0
    sput-object p1, Lcom/moonton/sdk/DeviceInformation;->mStaticContext:Landroid/app/Activity;

    sput-boolean p2, Lcom/moonton/sdk/DeviceInformation;->mBuildAll:Z

    invoke-static {v1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance p2, Lcom/moonton/sdk/RunnableThread;

    invoke-direct {p2, p0}, Lcom/moonton/sdk/RunnableThread;-><init>(Landroid/content/Context;)V

    sput-object p2, Lcom/moonton/sdk/DeviceInformation;->mRunnableThread:Lcom/moonton/sdk/RunnableThread;

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    sput-boolean v1, Lcom/moonton/sdk/DeviceInformation;->mIsInited:Z

    return-void
.end method

.method public static IsFinished()Z
    .locals 2

    sget-object v0, Lcom/moonton/sdk/DeviceInformation;->mThreadLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    sget-object v0, Lcom/moonton/sdk/DeviceInformation;->mDeviceParameters:Ljava/util/Map;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/moonton/sdk/DeviceInformation;->mThreadLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v0
.end method

.method public static LazyGetAll()Ljava/lang/String;
    .locals 2

    sget-boolean v0, Lcom/moonton/sdk/DeviceInformation;->mIsInited:Z

    if-nez v0, :cond_0

    const-string v0, "DeviceInformation"

    const-string v1, "LazyGetAll, must init first"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, ""

    return-object v0

    :cond_0
    sget-object v0, Lcom/moonton/sdk/DeviceInformation;->mStrAllParameters:Ljava/lang/String;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/moonton/sdk/DeviceInformation;->mStrAllParameters:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_1
    sget-object v0, Lcom/moonton/sdk/DeviceInformation;->mThreadLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    sget-object v0, Lcom/moonton/sdk/DeviceInformation;->mStrAllParameters:Ljava/lang/String;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/moonton/sdk/DeviceInformation;->mStrAllParameters:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    sget-object v0, Lcom/moonton/sdk/DeviceInformation;->mDeviceParameters:Ljava/util/Map;

    invoke-static {v0}, Lcom/moonton/sdk/DeviceInformation;->BuildAllParameters(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/moonton/sdk/DeviceInformation;->mStrAllParameters:Ljava/lang/String;

    :cond_3
    sget-object v0, Lcom/moonton/sdk/DeviceInformation;->mThreadLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    :cond_4
    sget-object v0, Lcom/moonton/sdk/DeviceInformation;->mStrAllParameters:Ljava/lang/String;

    return-object v0
.end method

.method public static SetParams(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/moonton/sdk/DeviceInformation;->mThreadLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    sput-object p0, Lcom/moonton/sdk/DeviceInformation;->mDeviceParameters:Ljava/util/Map;

    sget-object p0, Lcom/moonton/sdk/DeviceInformation;->mThreadLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    invoke-static {}, Lcom/moonton/sdk/DeviceInformation;->FillOtherParameters()V

    return-void
.end method
