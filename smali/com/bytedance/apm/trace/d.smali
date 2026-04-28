.class public Lcom/bytedance/apm/trace/d;
.super Ljava/lang/Object;
.source "PageTimeMonitor.java"

# interfaces
.implements Lcom/bytedance/services/apm/api/IActivityLifeObserver;


# instance fields
.field private a:J

.field private b:Ljava/lang/String;

.field private c:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private d:Ljava/lang/Runnable;

.field private e:Landroid/os/Handler;

.field private f:J

.field private g:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/bytedance/apm/trace/d;->a:J

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/bytedance/apm/trace/d;->e:Landroid/os/Handler;

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/trace/d;J)J
    .locals 0

    iput-wide p1, p0, Lcom/bytedance/apm/trace/d;->a:J

    return-wide p1
.end method

.method static synthetic a(Lcom/bytedance/apm/trace/d;)Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/d;->c:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    return-object p0
.end method

.method static synthetic a(Lcom/bytedance/apm/trace/d;Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/d;->c:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    return-object p1
.end method

.method static synthetic a(Lcom/bytedance/apm/trace/d;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/trace/d;->d:Ljava/lang/Runnable;

    return-object p1
.end method

.method private a(Landroid/app/Activity;)V
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/trace/d;->a:J

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/apm/trace/d;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/apm/trace/mapping/a;->queryViewId(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance p1, Lcom/bytedance/apm/trace/d$1;

    invoke-direct {p1, p0, v1, v0}, Lcom/bytedance/apm/trace/d$1;-><init>(Lcom/bytedance/apm/trace/d;Ljava/lang/ref/WeakReference;Ljava/lang/Integer;)V

    iput-object p1, p0, Lcom/bytedance/apm/trace/d;->c:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/apm/trace/d;->c:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    new-instance p1, Lcom/bytedance/apm/trace/d$2;

    invoke-direct {p1, p0, v1}, Lcom/bytedance/apm/trace/d$2;-><init>(Lcom/bytedance/apm/trace/d;Ljava/lang/ref/WeakReference;)V

    iput-object p1, p0, Lcom/bytedance/apm/trace/d;->d:Ljava/lang/Runnable;

    iget-object v0, p0, Lcom/bytedance/apm/trace/d;->e:Landroid/os/Handler;

    iget-wide v1, p0, Lcom/bytedance/apm/trace/d;->f:J

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static synthetic b(Lcom/bytedance/apm/trace/d;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/d;->d:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic c(Lcom/bytedance/apm/trace/d;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/d;->e:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic d(Lcom/bytedance/apm/trace/d;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/d;->a:J

    return-wide v0
.end method

.method static synthetic e(Lcom/bytedance/apm/trace/d;)J
    .locals 2

    iget-wide v0, p0, Lcom/bytedance/apm/trace/d;->f:J

    return-wide v0
.end method

.method static synthetic f(Lcom/bytedance/apm/trace/d;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/trace/d;->b:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public init()V
    .locals 2

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->getApmInitConfig()Lcom/bytedance/apm/config/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/config/c;->getMaxValidPageLoadTimeMs()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/apm/trace/d;->f:J

    invoke-static {}, Lcom/bytedance/apm/internal/ApmDelegate;->getInstance()Lcom/bytedance/apm/internal/ApmDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/internal/ApmDelegate;->getApmInitConfig()Lcom/bytedance/apm/config/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/apm/config/c;->isViewIdmonitorPageSwitch()Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/apm/trace/d;->g:Z

    invoke-static {}, Lcom/bytedance/apm/core/ActivityLifeObserver;->getInstance()Lcom/bytedance/apm/core/ActivityLifeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/bytedance/apm/core/ActivityLifeObserver;->register(Lcom/bytedance/services/apm/api/IActivityLifeObserver;)V

    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    iget-boolean p2, p0, Lcom/bytedance/apm/trace/d;->g:Z

    if-nez p2, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-direct {p0, p1}, Lcom/bytedance/apm/trace/d;->a(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public onActivityPause(Landroid/app/Activity;)V
    .locals 2

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/bytedance/apm/trace/d;->a:J

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/trace/d;->c:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/apm/trace/d;->c:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iput-object v1, p0, Lcom/bytedance/apm/trace/d;->c:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    :cond_0
    iget-object p1, p0, Lcom/bytedance/apm/trace/d;->d:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/bytedance/apm/trace/d;->e:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v1, p0, Lcom/bytedance/apm/trace/d;->d:Ljava/lang/Runnable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method public onActivityResume(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onBackground(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onChange(Landroid/app/Activity;Landroidx/fragment/app/Fragment;)V
    .locals 0

    return-void
.end method

.method public onFront(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
