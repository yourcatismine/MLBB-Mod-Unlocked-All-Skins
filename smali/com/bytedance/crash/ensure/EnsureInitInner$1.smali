.class final Lcom/bytedance/crash/ensure/EnsureInitInner$1;
.super Ljava/lang/Object;
.source "EnsureInitInner.java"

# interfaces
.implements Lcom/bytedance/services/apm/api/IEnsure;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/ensure/a;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ensureFalse(Z)Z
    .locals 3

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "EnsureFalse"

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return p1
.end method

.method public ensureFalse(ZLjava/lang/String;)Z
    .locals 3

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "EnsureFalse"

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v1, v2}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return p1
.end method

.method public ensureFalse(ZLjava/lang/String;Ljava/util/Map;)Z
    .locals 2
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

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "EnsureFalse"

    invoke-virtual {v0, p2, v1, p3}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return p1
.end method

.method public ensureNotEmpty(Ljava/util/Collection;)Z
    .locals 3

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

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "EnsureNotEmpty"

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_1
    return p1
.end method

.method public ensureNotNull(Ljava/lang/Object;)Z
    .locals 3

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "EnsureNotNull"

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_1
    return p1
.end method

.method public ensureNotNull(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 3

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "EnsureNotNull"

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v1, v2}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_1
    return p1
.end method

.method public ensureNotReachHere()V
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "EnsureNotReachHere"

    invoke-virtual {v0, v1, v2, v1}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public ensureNotReachHere(Ljava/lang/String;)V
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "EnsureNotReachHere"

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public ensureNotReachHere(Ljava/lang/String;Ljava/util/Map;)V
    .locals 2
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

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "EnsureNotReachHere"

    invoke-virtual {v0, p1, v1, p2}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public ensureNotReachHere(Ljava/lang/Throwable;)V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/EnsureImpl;->needReport(Ljava/lang/Throwable;)Z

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

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/EnsureImpl;->needReport(Ljava/lang/Throwable;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Lcom/bytedance/crash/upload/i;->reportException(Ljava/lang/Throwable;Ljava/lang/String;Z)V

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

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/EnsureImpl;->needReport(Ljava/lang/Throwable;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    const-string v1, "core_exception_monitor"

    invoke-static {p1, p2, v0, p3, v1}, Lcom/bytedance/crash/upload/i;->reportException(Ljava/lang/Throwable;Ljava/lang/String;ZLjava/util/Map;Ljava/lang/String;)V

    return-void
.end method

.method public ensureTrue(Z)Z
    .locals 3

    if-nez p1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "EnsureTrue"

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return p1
.end method

.method public ensureTrue(ZLjava/lang/String;)Z
    .locals 3

    if-nez p1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "EnsureTrue"

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v1, v2}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return p1
.end method

.method public ensureTrue(ZLjava/lang/String;Ljava/util/Map;)Z
    .locals 2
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

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "EnsureTrue"

    invoke-virtual {v0, p2, v1, p3}, Lcom/bytedance/crash/EnsureImpl;->report(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return p1
.end method

.method public reportLogException(ILjava/lang/Throwable;Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/bytedance/crash/EnsureImpl;->reportLogE(ILjava/lang/Throwable;Ljava/lang/String;)V

    return-void
.end method

.method public reportLogException(Ljava/lang/Throwable;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/bytedance/crash/ensure/EnsureInitInner$1;->ensureNotReachHere(Ljava/lang/Throwable;)V

    return-void
.end method

.method public reportLogException(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/crash/ensure/EnsureInitInner$1;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V

    return-void
.end method
