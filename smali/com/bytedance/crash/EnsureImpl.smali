.class public Lcom/bytedance/crash/EnsureImpl;
.super Ljava/lang/Object;
.source "EnsureImpl.java"


# static fields
.field public static final NPTH_CATCH:Ljava/lang/String; = "NPTH_CATCH"

.field private static final a:I = 0x5


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/bytedance/crash/ensure/a;->init()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p1, p2}, Lcom/bytedance/crash/upload/i;->a(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method

.method public ensureFalse(Z)Z
    .locals 2

    if-eqz p1, :cond_0

    const-string v0, "EnsureFalse"

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, v1}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return p1
.end method

.method public ensureFalse(ZLjava/lang/String;)Z
    .locals 2

    if-eqz p1, :cond_0

    const-string v0, "EnsureFalse"

    const/4 v1, 0x0

    invoke-virtual {p0, p2, v0, v1}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return p1
.end method

.method public ensureFalse(ZLjava/lang/String;Ljava/util/Map;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    if-eqz p1, :cond_0

    const-string v0, "EnsureFalse"

    invoke-virtual {p0, p2, v0, p3}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return p1
.end method

.method public ensureNotEmpty(Ljava/util/Collection;)Z
    .locals 2

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    const-string v0, "EnsureNotEmpty"

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, v1}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_1
    return p1
.end method

.method public ensureNotNull(Ljava/lang/Object;)Z
    .locals 2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    const-string v0, "EnsureNotNull"

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, v1}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_1
    return p1
.end method

.method public ensureNotNull(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    const-string v0, "EnsureNotNull"

    const/4 v1, 0x0

    invoke-virtual {p0, p2, v0, v1}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_1
    return p1
.end method

.method public ensureNotReachHere()V
    .locals 2

    const/4 v0, 0x0

    const-string v1, "EnsureNotReachHere"

    invoke-virtual {p0, v0, v1, v0}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public ensureNotReachHere(Ljava/lang/String;)V
    .locals 2

    const-string v0, "EnsureNotReachHere"

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public ensureNotReachHere(Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "EnsureNotReachHere"

    invoke-virtual {p0, p1, v0, p2}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public ensureNotReachHere(Ljava/lang/Throwable;)V
    .locals 2

    invoke-virtual {p0, p1}, Lcom/bytedance/crash/EnsureImpl;->needReport(Ljava/lang/Throwable;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/bytedance/crash/upload/i;->reportException(Ljava/lang/Throwable;Ljava/lang/String;Z)V

    return-void
.end method

.method public ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0, p1}, Lcom/bytedance/crash/EnsureImpl;->needReport(Ljava/lang/Throwable;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Lcom/bytedance/crash/upload/i;->reportException(Ljava/lang/Throwable;Ljava/lang/String;Z)V

    return-void
.end method

.method public ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Lcom/bytedance/crash/util/n;->filterException(Ljava/lang/Throwable;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    invoke-static {p1, p2, v0, p3}, Lcom/bytedance/crash/upload/i;->reportException(Ljava/lang/Throwable;Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method public ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;Ljava/util/Map;)V
    .locals 2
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

    invoke-virtual {p0, p1}, Lcom/bytedance/crash/EnsureImpl;->needReport(Ljava/lang/Throwable;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    const-string v1, "core_exception_monitor"

    invoke-static {p1, p2, v0, p3, v1}, Lcom/bytedance/crash/upload/i;->reportException(Ljava/lang/Throwable;Ljava/lang/String;ZLjava/util/Map;Ljava/lang/String;)V

    return-void
.end method

.method public ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p2}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    invoke-static {p2, p1}, Lcom/bytedance/crash/runtime/m;->reportErr(Ljava/lang/Throwable;Ljava/lang/String;)V

    return-void
.end method

.method public ensureTrue(Z)Z
    .locals 2

    if-nez p1, :cond_0

    const-string v0, "EnsureTrue"

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, v1}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return p1
.end method

.method public ensureTrue(ZLjava/lang/String;)Z
    .locals 2

    if-nez p1, :cond_0

    const-string v0, "EnsureTrue"

    const/4 v1, 0x0

    invoke-virtual {p0, p2, v0, v1}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return p1
.end method

.method public ensureTrue(ZLjava/lang/String;Ljava/util/Map;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    if-nez p1, :cond_0

    const-string v0, "EnsureTrue"

    invoke-virtual {p0, p2, v0, p3}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return p1
.end method

.method public needReport(Ljava/lang/Throwable;)Z
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->isEnsureEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/bytedance/crash/util/n;->filterException(Ljava/lang/Throwable;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/ConfigManager;->isEnsureEnable()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x5

    invoke-static {v0, v1, p1, p2, p3}, Lcom/bytedance/crash/upload/i;->report([Ljava/lang/StackTraceElement;ILjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public reportLogE(ILjava/lang/Throwable;Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0, p2}, Lcom/bytedance/crash/EnsureImpl;->needReport(Ljava/lang/Throwable;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x0

    invoke-static {p2, p3, p1}, Lcom/bytedance/crash/upload/i;->reportException(Ljava/lang/Throwable;Ljava/lang/String;Z)V

    return-void
.end method

.method public reportLogException(ILjava/lang/Throwable;Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0, p1, p2, p3}, Lcom/bytedance/crash/EnsureImpl;->reportLogE(ILjava/lang/Throwable;Ljava/lang/String;)V

    return-void
.end method

.method public reportLogException(Ljava/lang/Throwable;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHere(Ljava/lang/Throwable;)V

    return-void
.end method

.method public reportLogException(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V

    return-void
.end method
