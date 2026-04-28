.class public Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;
.super Ljava/lang/Object;
.source "GameSdkLibraryLoader.java"


# annotations
.annotation runtime Lcom/ttnet/gsdk/org/chromium/base/annotations/JNINamespace;
    value = "cronet"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader$Natives;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final LIBRARY_NAME:Ljava/lang/String; = "ssgamesdkcronet"

.field private static final TAG:Ljava/lang/String; = "GameSdkLibraryLoader"

.field private static final sInitThread:Landroid/os/HandlerThread;

.field private static volatile sInitThreadInitDone:Z

.field private static volatile sLibraryLoaded:Z

.field private static final sLoadLock:Ljava/lang/Object;

.field private static final sWaitForLibLoad:Landroid/os/ConditionVariable;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sLoadLock:Ljava/lang/Object;

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "GameSdkInit"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sInitThread:Landroid/os/HandlerThread;

    new-instance v0, Landroid/os/ConditionVariable;

    invoke-direct {v0}, Landroid/os/ConditionVariable;-><init>()V

    sput-object v0, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sWaitForLibLoad:Landroid/os/ConditionVariable;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ensureInitialized(Landroid/content/Context;Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;)V
    .locals 2

    sget-object v0, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sLoadLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sInitThreadInitDone:Z

    if-nez v1, :cond_1

    invoke-static {p0}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->initApplicationContext(Landroid/content/Context;)V

    sget-object p0, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sInitThread:Landroid/os/HandlerThread;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Landroid/os/HandlerThread;->start()V

    :cond_0
    new-instance p0, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader$1;

    invoke-direct {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader$1;-><init>()V

    invoke-static {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->postToInitThread(Ljava/lang/Runnable;)V

    :cond_1
    sget-boolean p0, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sLibraryLoaded:Z

    if-nez p0, :cond_2

    invoke-static {p1}, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->loadCronetLibrary(Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;)V

    const/4 p0, 0x1

    sput-boolean p0, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sLibraryLoaded:Z

    sget-object p0, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sWaitForLibLoad:Landroid/os/ConditionVariable;

    invoke-virtual {p0}, Landroid/os/ConditionVariable;->open()V

    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static ensureInitializedFromNative()V
    .locals 2

    sget-object v0, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sLoadLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_0
    sput-boolean v1, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sLibraryLoaded:Z

    sget-object v1, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sWaitForLibLoad:Landroid/os/ConditionVariable;

    invoke-virtual {v1}, Landroid/os/ConditionVariable;->open()V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->getApplicationByReflection()Landroid/content/Context;

    move-result-object v0

    :cond_0
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->ensureInitialized(Landroid/content/Context;Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;)V

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method static ensureInitializedOnInitThread()V
    .locals 1

    sget-boolean v0, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sInitThreadInitDone:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;->init()Lcom/ttnet/gsdk/org/chromium/net/AndroidCellularSignalStrength;

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->init()Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;

    invoke-static {}, Lcom/ttnet/gsdk/org/chromium/net/NetworkChangeNotifier;->registerToReceiveNotificationsAlways()V

    sget-object v0, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sWaitForLibLoad:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->block()V

    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoaderJni;->get()Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader$Natives;

    move-result-object v0

    invoke-interface {v0}, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader$Natives;->gameSdkInitOnInitThread()V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sInitThreadInitDone:Z

    return-void
.end method

.method public static getApplicationByReflection()Landroid/content/Context;
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "android.app.ActivityThread"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "currentApplication"

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    move-object v3, v1

    check-cast v3, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception v2

    sget-object v3, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "getApplicationByReflection:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v3, v2, v0}, Lcom/ttnet/gsdk/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method

.method private static loadCronetLibrary(Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;)V
    .locals 3

    invoke-virtual {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->getCronetSoPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object p0, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->TAG:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v2, "cronet so load: %s"

    invoke-static {p0, v2, v1}, Lcom/ttnet/gsdk/org/chromium/base/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v0}, Ljava/lang/System;->load(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->libraryLoader()Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder$LibraryLoader;

    move-result-object v0

    const-string/jumbo v1, "ssgamesdkcronet"

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder;->libraryLoader()Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder$LibraryLoader;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/ttnet/gsdk/net/impl/GameSdkContextBuilder$LibraryLoader;->loadLibrary(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static onInitThread()Z
    .locals 2

    sget-object v0, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sInitThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static postToInitThread(Ljava/lang/Runnable;)V
    .locals 2

    invoke-static {}, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->onInitThread()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Lcom/ttnet/gsdk/net/impl/GameSdkLibraryLoader;->sInitThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method private static setNetworkThreadPriorityOnNetworkThread(I)V
    .locals 0

    invoke-static {p0}, Landroid/os/Process;->setThreadPriority(I)V

    return-void
.end method
