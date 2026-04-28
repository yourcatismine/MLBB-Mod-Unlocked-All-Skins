.class public Lgsdk/impl/crash/isolate/c;
.super Ljava/lang/Object;
.source "NativeCrashMonitorLifecycleCallback.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# instance fields
.field private final a:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final b:Ljava/lang/String;

.field private final c:Landroid/content/Context;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lgsdk/impl/crash/isolate/c;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p1, p0, Lgsdk/impl/crash/isolate/c;->b:Ljava/lang/String;

    iput-object p2, p0, Lgsdk/impl/crash/isolate/c;->c:Landroid/content/Context;

    return-void
.end method

.method static synthetic a(Lgsdk/impl/crash/isolate/c;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lgsdk/impl/crash/isolate/c;->c:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedance/ttgame/module/crash/CrashService;->getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isGameProcess()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-static {p1}, Lcom/ss/android/common/applog/TeaAgent;->onActivityCreate(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashService;->getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isGameProcess()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/ss/android/common/applog/TeaAgent;->onPause(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 3

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashService;->getConfig()Lcom/bytedance/ttgame/module/crash/CrashInitConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/ttgame/module/crash/CrashInitConfig;->isGameProcess()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/ss/android/common/applog/TeaAgent;->onResume(Landroid/content/Context;)V

    :cond_0
    iget-object v0, p0, Lgsdk/impl/crash/isolate/c;->b:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lgsdk/impl/crash/isolate/c;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lgsdk/impl/crash/isolate/c$1;

    invoke-direct {v0, p0}, Lgsdk/impl/crash/isolate/c$1;-><init>(Lgsdk/impl/crash/isolate/c;)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
