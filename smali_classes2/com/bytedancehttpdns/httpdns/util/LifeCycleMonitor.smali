.class public Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;
.super Ljava/lang/Object;
.source "LifeCycleMonitor.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor$AppStateListener;
    }
.end annotation


# static fields
.field private static final ENTER_BACKGROUND_DELAY_TIME:I = 0x7530

.field private static mAppAlive:Z

.field private static sHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;


# instance fields
.field private mListener:Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor$AppStateListener;

.field private mRunnable:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor$1;

    invoke-direct {v2}, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor$1;-><init>()V

    invoke-direct {v0, v1, v2}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;-><init>(Landroid/os/Looper;Lcom/bytedancehttpdns/httpdns/util/WeakHandler$IHandler;)V

    sput-object v0, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->sHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor$2;

    invoke-direct {v0, p0}, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor$2;-><init>(Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;)V

    iput-object v0, p0, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->mRunnable:Ljava/lang/Runnable;

    invoke-static {}, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->getActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->mAppAlive:Z

    :cond_0
    return-void
.end method

.method static synthetic access$000()Z
    .locals 1

    sget-boolean v0, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->mAppAlive:Z

    return v0
.end method

.method static synthetic access$002(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->mAppAlive:Z

    return p0
.end method

.method static synthetic access$100(Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;)Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor$AppStateListener;
    .locals 0

    iget-object p0, p0, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->mListener:Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor$AppStateListener;

    return-object p0
.end method

.method private static getActivity()Landroid/app/Activity;
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentActivityThread"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "mActivities"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "paused"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v5, v2}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v1, "activity"

    invoke-virtual {v4, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :cond_2
    return-object v0

    :catchall_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    return-object v0
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 3

    sget-boolean p1, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->mAppAlive:Z

    if-eqz p1, :cond_0

    sget-object p1, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->sHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->mRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7530

    invoke-virtual {p1, v0, v1, v2}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 1

    sget-boolean p1, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->mAppAlive:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    sput-boolean p1, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->mAppAlive:Z

    iget-object p1, p0, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->mListener:Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor$AppStateListener;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor$AppStateListener;->onEnterToForeground()V

    :cond_0
    sget-object p1, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->sHandler:Lcom/bytedancehttpdns/httpdns/util/WeakHandler;

    iget-object v0, p0, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Lcom/bytedancehttpdns/httpdns/util/WeakHandler;->removeCallbacks(Ljava/lang/Runnable;)V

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

.method public setAppStateChangedListener(Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor$AppStateListener;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor;->mListener:Lcom/bytedancehttpdns/httpdns/util/LifeCycleMonitor$AppStateListener;

    return-void
.end method
