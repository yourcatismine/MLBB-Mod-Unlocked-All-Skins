.class Lcom/bytedance/crash/nativecrash/e$b;
.super Ljava/lang/Object;
.source "NativeCrashFileManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/crash/nativecrash/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/nativecrash/e;

.field private final b:Lcom/bytedance/crash/nativecrash/j;

.field private final c:Lcom/bytedance/crash/nativecrash/b;

.field private final d:Ljava/io/File;


# direct methods
.method public constructor <init>(Lcom/bytedance/crash/nativecrash/e;Ljava/io/File;)V
    .locals 3

    iput-object p1, p0, Lcom/bytedance/crash/nativecrash/e$b;->a:Lcom/bytedance/crash/nativecrash/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/bytedance/crash/nativecrash/e$b;->d:Ljava/io/File;

    new-instance p1, Lcom/bytedance/crash/nativecrash/b;

    invoke-direct {p1, p2}, Lcom/bytedance/crash/nativecrash/b;-><init>(Ljava/io/File;)V

    iput-object p1, p0, Lcom/bytedance/crash/nativecrash/e$b;->c:Lcom/bytedance/crash/nativecrash/b;

    new-instance v0, Lcom/bytedance/crash/nativecrash/j;

    invoke-virtual {p0}, Lcom/bytedance/crash/nativecrash/e$b;->a()J

    move-result-wide v1

    invoke-direct {v0, p2, v1, v2}, Lcom/bytedance/crash/nativecrash/j;-><init>(Ljava/io/File;J)V

    iput-object v0, p0, Lcom/bytedance/crash/nativecrash/e$b;->b:Lcom/bytedance/crash/nativecrash/j;

    invoke-virtual {p1}, Lcom/bytedance/crash/nativecrash/b;->isUsable()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/j;->getBacktrace()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-virtual {v0, p2}, Lcom/bytedance/crash/nativecrash/j;->rebuild(Ljava/io/File;)V

    :cond_0
    return-void
.end method

.method static synthetic a(Lcom/bytedance/crash/nativecrash/e$b;)Lcom/bytedance/crash/nativecrash/b;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/nativecrash/e$b;->c:Lcom/bytedance/crash/nativecrash/b;

    return-object p0
.end method

.method static synthetic b(Lcom/bytedance/crash/nativecrash/e$b;)Lcom/bytedance/crash/nativecrash/j;
    .locals 0

    iget-object p0, p0, Lcom/bytedance/crash/nativecrash/e$b;->b:Lcom/bytedance/crash/nativecrash/j;

    return-object p0
.end method


# virtual methods
.method a()J
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e$b;->c:Lcom/bytedance/crash/nativecrash/b;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/b;->getMap()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "start_time"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :goto_1
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method b()Ljava/io/File;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e$b;->d:Ljava/io/File;

    return-object v0
.end method

.method c()Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e$b;->c:Lcom/bytedance/crash/nativecrash/b;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/b;->isUsable()Z

    move-result v0

    return v0
.end method

.method d()Z
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/bytedance/crash/nativecrash/e$b;->b:Lcom/bytedance/crash/nativecrash/j;

    invoke-virtual {v1}, Lcom/bytedance/crash/nativecrash/j;->getThreadName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/crash/nativecrash/e$b;->b:Lcom/bytedance/crash/nativecrash/j;

    invoke-virtual {v1}, Lcom/bytedance/crash/nativecrash/j;->getBacktrace()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/crash/nativecrash/e$b;->b:Lcom/bytedance/crash/nativecrash/j;

    invoke-virtual {v1}, Lcom/bytedance/crash/nativecrash/j;->getThreadName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "XAsanTracker"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/bytedance/crash/nativecrash/e$b;->b:Lcom/bytedance/crash/nativecrash/j;

    invoke-virtual {v1}, Lcom/bytedance/crash/nativecrash/j;->getBacktrace()Ljava/lang/String;

    move-result-object v1

    const-string v2, "libnpth_xasan"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :catchall_0
    move-exception v1

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    const-string v3, "NPTH_CATCH"

    invoke-virtual {v2, v3, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method e()J
    .locals 3

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e$b;->c:Lcom/bytedance/crash/nativecrash/b;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/b;->getMap()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "crash_time"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :goto_1
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method f()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/nativecrash/e$b;->c:Lcom/bytedance/crash/nativecrash/b;

    invoke-virtual {v0}, Lcom/bytedance/crash/nativecrash/b;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
