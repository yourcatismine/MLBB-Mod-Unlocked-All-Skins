.class public Lcom/bytedance/apm/l;
.super Ljava/lang/Object;
.source "MonitorCoreExceptionManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/apm/l$a;,
        Lcom/bytedance/apm/l$b;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "apm_"


# instance fields
.field private b:Lcom/bytedance/apm/l$a;

.field private c:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/apm/l;->c:Ljava/util/HashSet;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/apm/l$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/apm/l;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/bytedance/apm/l;)Lcom/bytedance/apm/l$a;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/apm/l;->b:Lcom/bytedance/apm/l$a;

    return-object p0
.end method

.method private a()V
    .locals 2

    invoke-static {}, Lcom/bytedance/monitor/util/thread/c;->getAsyncTaskManagerInstance()Lcom/bytedance/monitor/util/thread/d;

    move-result-object v0

    new-instance v1, Lcom/bytedance/apm/l$1;

    invoke-direct {v1, p0}, Lcom/bytedance/apm/l$1;-><init>(Lcom/bytedance/apm/l;)V

    invoke-interface {v0, v1}, Lcom/bytedance/monitor/util/thread/d;->setExceptionListener(Lcom/bytedance/monitor/util/thread/d$a;)V

    return-void
.end method

.method public static getInstance()Lcom/bytedance/apm/l;
    .locals 1

    invoke-static {}, Lcom/bytedance/apm/l$b;->a()Lcom/bytedance/apm/l;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/bytedance/apm/l;->b:Lcom/bytedance/apm/l$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, Lcom/bytedance/apm/l$a;->directReportError(Ljava/lang/Throwable;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :cond_0
    :goto_0
    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result p2

    if-nez p2, :cond_1

    invoke-static {}, Lcom/bytedance/apm/c;->isLocalChannel()Z

    move-result p2

    if-nez p2, :cond_1

    return-void

    :cond_1
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public ensureNotReachHere(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/l;->b:Lcom/bytedance/apm/l$a;

    const-string v1, "apm_"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/l;->c:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/l;->c:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/bytedance/apm/l;->b:Lcom/bytedance/apm/l$a;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/bytedance/apm/l$a;->ensureNotReachHere(Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    const-string p1, "ensureNotReachHere"

    invoke-static {v1, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/System;->exit(I)V

    :cond_1
    return-void
.end method

.method public ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/bytedance/apm/l;->b:Lcom/bytedance/apm/l$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/l;->c:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/l;->c:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/bytedance/apm/l;->b:Lcom/bytedance/apm/l$a;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "apm_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/bytedance/apm/l$a;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/bytedance/apm/c;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    return-void
.end method

.method public ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/apm/l;->b:Lcom/bytedance/apm/l$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/l;->c:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/apm/l;->c:Ljava/util/HashSet;

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/bytedance/apm/l;->b:Lcom/bytedance/apm/l$a;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "apm_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p1, p2, p3}, Lcom/bytedance/apm/l$a;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return-void
.end method

.method public setExceptionCallback(Lcom/bytedance/apm/l$a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm/l;->b:Lcom/bytedance/apm/l$a;

    invoke-direct {p0}, Lcom/bytedance/apm/l;->a()V

    return-void
.end method
