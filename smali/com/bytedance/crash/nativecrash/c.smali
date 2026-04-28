.class public Lcom/bytedance/crash/nativecrash/c;
.super Ljava/lang/Object;
.source "ExitReasonMonitor.java"


# static fields
.field private static final a:I = 0x32

.field private static b:Lcom/bytedance/crash/util/t;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/crash/util/t<",
            "Ljava/lang/Integer;",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static c:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static a()V
    .locals 3

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/c;->c:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/nativecrash/c;->c:Z

    invoke-static {}, Lcom/bytedance/crash/util/c;->enableProcessExitReason()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/nativecrash/c;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    invoke-static {}, Lcom/bytedance/crash/nativecrash/c;->c()V

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_1
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :goto_1
    return-void

    :catchall_1
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/nativecrash/c;->c()V

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method private static a(ILjava/io/File;Landroid/app/ApplicationExitInfo;)V
    .locals 10

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/bytedance/crash/nativecrash/c$2;

    invoke-direct {v2, v1}, Lcom/bytedance/crash/nativecrash/c$2;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v2}, Lcom/bytedance/crash/upload/d;->scanJavaCrashlog(Ljava/util/HashMap;Ljava/io/FilenameFilter;)V

    new-instance v2, Lcom/bytedance/crash/nativecrash/c$3;

    invoke-direct {v2, v1}, Lcom/bytedance/crash/nativecrash/c$3;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v2}, Lcom/bytedance/crash/upload/d;->scanNativeCrashlog(Ljava/util/HashMap;Ljava/io/FilenameFilter;)V

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/upload/d$b;

    iget v4, v1, Lcom/bytedance/crash/upload/d$b;->mPid:I

    if-eq v4, p0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, v1, Lcom/bytedance/crash/upload/d$b;->mJavaCrashFiles:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    const-string v0, "has_exit_info"

    const-string v4, "has_kill_info"

    if-nez p0, :cond_2

    new-instance p0, Ljava/io/File;

    const-string v5, "hasJavaCrash"

    invoke-direct {p0, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/bytedance/crash/util/m;->tryCreateNewFile(Ljava/io/File;)V

    iget-object p0, v1, Lcom/bytedance/crash/upload/d$b;->mJavaCrashFiles:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/bytedance/crash/upload/d$a;

    :try_start_0
    new-instance v8, Ljava/io/File;

    iget-object v9, v7, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    invoke-direct {v8, v9, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9, v3}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    nop

    :goto_2
    new-instance v8, Ljava/io/File;

    iget-object v9, v7, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    invoke-direct {v8, v9, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v8}, Lcom/bytedance/crash/util/m;->tryCreateNewFile(Ljava/io/File;)V

    iget-object v7, v7, Lcom/bytedance/crash/upload/d$a;->mCrashType:Lcom/bytedance/crash/CrashType;

    sget-object v8, Lcom/bytedance/crash/CrashType;->ANR:Lcom/bytedance/crash/CrashType;

    if-ne v7, v8, :cond_1

    const/4 v6, 0x1

    goto :goto_1

    :cond_1
    const/4 v5, 0x1

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    const/4 v6, 0x0

    :cond_3
    iget-object p0, v1, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_5

    new-instance p0, Ljava/io/File;

    const-string v7, "hasNativeCrash"

    invoke-direct {p0, p1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/bytedance/crash/util/m;->tryCreateNewFile(Ljava/io/File;)V

    iget-object p0, v1, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/upload/d$a;

    :try_start_1
    new-instance v7, Ljava/io/File;

    iget-object v8, v1, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    invoke-direct {v7, v8, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8, v3}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    new-instance v7, Ljava/io/File;

    iget-object v1, v1, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    invoke-direct {v7, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7}, Lcom/bytedance/crash/util/m;->tryCreateNewFile(Ljava/io/File;)V

    goto :goto_3

    :cond_4
    const/4 p0, 0x1

    goto :goto_4

    :cond_5
    const/4 p0, 0x0

    goto :goto_4

    :cond_6
    const/4 p0, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_4
    :try_start_2
    const-string p1, "exit_reason_monitor"

    invoke-static {p1}, Lcom/bytedance/crash/runtime/m;->newEvent(Ljava/lang/String;)Lcom/bytedance/crash/runtime/m$a;

    move-result-object p1

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const-string v4, "main_process"

    aput-object v4, v1, v3

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Landroid/app/ApplicationExitInfo;->getProcessName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v2

    invoke-virtual {p1, v1}, Lcom/bytedance/crash/runtime/m$a;->addCategories([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    new-array v1, v0, [Ljava/lang/Object;

    const-string v4, "reason"

    aput-object v4, v1, v3

    invoke-static {}, Lcom/bytedance/crash/util/c;->a()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v2

    invoke-virtual {p1, v1}, Lcom/bytedance/crash/runtime/m$a;->addCategories([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    new-array v1, v0, [Ljava/lang/Object;

    const-string v4, "sub_reason"

    aput-object v4, v1, v3

    invoke-static {}, Lcom/bytedance/crash/util/c;->b()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Lcom/bytedance/crash/util/c;->b(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v2

    invoke-virtual {p1, v1}, Lcom/bytedance/crash/runtime/m$a;->addCategories([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    new-array v1, v0, [Ljava/lang/Object;

    const-string v4, "description"

    aput-object v4, v1, v3

    invoke-virtual {p2}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v2

    invoke-virtual {p1, v1}, Lcom/bytedance/crash/runtime/m$a;->addCategories([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    new-array v1, v0, [Ljava/lang/Object;

    const-string v4, "status"

    aput-object v4, v1, v3

    invoke-virtual {p2}, Landroid/app/ApplicationExitInfo;->getStatus()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v2

    invoke-virtual {p1, v1}, Lcom/bytedance/crash/runtime/m$a;->addCategories([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    new-array v1, v0, [Ljava/lang/Object;

    const-string v4, "importance"

    aput-object v4, v1, v3

    invoke-virtual {p2}, Landroid/app/ApplicationExitInfo;->getImportance()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v2

    invoke-virtual {p1, v1}, Lcom/bytedance/crash/runtime/m$a;->addCategories([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    new-array v1, v0, [Ljava/lang/Object;

    const-string v4, "pss"

    aput-object v4, v1, v3

    invoke-virtual {p2}, Landroid/app/ApplicationExitInfo;->getPss()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v2

    invoke-virtual {p1, v1}, Lcom/bytedance/crash/runtime/m$a;->addMetrics([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    new-array v1, v0, [Ljava/lang/Object;

    const-string v4, "rss"

    aput-object v4, v1, v3

    invoke-virtual {p2}, Landroid/app/ApplicationExitInfo;->getRss()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v2

    invoke-virtual {p1, v1}, Lcom/bytedance/crash/runtime/m$a;->addMetrics([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    new-array p2, v0, [Ljava/lang/Object;

    const-string v1, "find_java"

    aput-object v1, p2, v3

    invoke-static {v5}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p2, v2

    invoke-virtual {p1, p2}, Lcom/bytedance/crash/runtime/m$a;->addCategories([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    new-array p2, v0, [Ljava/lang/Object;

    const-string v1, "find_anr"

    aput-object v1, p2, v3

    invoke-static {v6}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p2, v2

    invoke-virtual {p1, p2}, Lcom/bytedance/crash/runtime/m$a;->addCategories([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    new-array p2, v0, [Ljava/lang/Object;

    const-string v0, "find_native"

    aput-object v0, p2, v3

    invoke-static {p0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p0

    aput-object p0, p2, v2

    invoke-virtual {p1, p2}, Lcom/bytedance/crash/runtime/m$a;->addCategories([Ljava/lang/Object;)Lcom/bytedance/crash/runtime/m$a;

    invoke-virtual {p1}, Lcom/bytedance/crash/runtime/m$a;->upload()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    return-void
.end method

.method static b()V
    .locals 9

    invoke-static {}, Lcom/bytedance/crash/util/c;->getProcessExitReasons()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/nativecrash/c;->d()J

    move-result-wide v1

    new-instance v3, Lcom/bytedance/crash/nativecrash/c$1;

    invoke-direct {v3}, Lcom/bytedance/crash/nativecrash/c$1;-><init>()V

    invoke-interface {v0, v3}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/bytedance/crash/nativecrash/i;->b:Ljava/io/File;

    const-string v5, "exit_info"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ApplicationExitInfo;

    invoke-virtual {v4}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v5

    cmp-long v7, v5, v1

    if-gez v7, :cond_1

    goto :goto_4

    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/app/ApplicationExitInfo;->getPid()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    :cond_2
    new-instance v5, Ljava/util/Properties;

    invoke-direct {v5}, Ljava/util/Properties;-><init>()V

    invoke-static {v4, v5}, Lcom/bytedance/crash/util/c;->ExitInfoToProp(Landroid/app/ApplicationExitInfo;Ljava/util/Properties;)V

    const/4 v7, 0x0

    :try_start_0
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string v6, "exitInfo"

    invoke-virtual {v5, v8, v6}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-static {v8}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v7, v8

    goto :goto_3

    :catch_0
    move-exception v5

    move-object v7, v8

    goto :goto_1

    :catchall_1
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v5

    :goto_1
    :try_start_2
    invoke-static {v5}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-static {v7}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    :goto_2
    invoke-static {v4}, Lcom/bytedance/crash/nativecrash/i;->a(Landroid/app/ApplicationExitInfo;)Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4}, Landroid/app/ApplicationExitInfo;->getPid()I

    move-result v6

    invoke-static {v6, v5, v4}, Lcom/bytedance/crash/nativecrash/c;->a(ILjava/io/File;Landroid/app/ApplicationExitInfo;)V

    invoke-static {v4}, Lcom/bytedance/crash/nativecrash/i;->b(Landroid/app/ApplicationExitInfo;)V

    goto :goto_0

    :goto_3
    invoke-static {v7}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    throw v0

    :cond_3
    :goto_4
    invoke-static {}, Lcom/bytedance/crash/nativecrash/c;->e()V

    return-void
.end method

.method static c()V
    .locals 5

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/bytedance/crash/nativecrash/i;->b:Ljava/io/File;

    const-string v2, "exit_info"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    const/16 v2, 0x32

    invoke-static {v2}, Lcom/bytedance/crash/runtime/b;->getExitReasonLimit(I)I

    move-result v2

    array-length v3, v1

    if-le v3, v2, :cond_2

    invoke-static {v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_2

    new-instance v3, Ljava/io/File;

    aget-object v4, v1, v2

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static d()J
    .locals 4

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/bytedance/crash/nativecrash/i;->b:Ljava/io/File;

    const-string v2, "lastReasonTime"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const-wide/16 v2, -0x1

    if-eqz v1, :cond_0

    :try_start_0
    invoke-static {v0}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2, v3}, Lcom/bytedance/crash/nativecrash/i;->decodeWithCatch(Ljava/lang/String;J)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    :cond_0
    return-wide v2
.end method

.method private static e()V
    .locals 3

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/bytedance/crash/nativecrash/i;->b:Ljava/io/File;

    const-string v2, "lastReasonTime"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static getAllExitInfo()Lcom/bytedance/crash/util/t;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/bytedance/crash/util/t<",
            "Ljava/lang/Integer;",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/crash/nativecrash/c;->b:Lcom/bytedance/crash/util/t;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/bytedance/crash/nativecrash/i;->b:Ljava/io/File;

    const-string v2, "exit_info"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Lcom/bytedance/crash/util/t;

    invoke-direct {v1}, Lcom/bytedance/crash/util/t;-><init>()V

    sput-object v1, Lcom/bytedance/crash/nativecrash/c;->b:Lcom/bytedance/crash/util/t;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v0, Lcom/bytedance/crash/nativecrash/c;->b:Lcom/bytedance/crash/util/t;

    return-object v0

    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/bytedance/crash/nativecrash/c;->b:Lcom/bytedance/crash/util/t;

    return-object v0

    :cond_2
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, v0, v3

    const-string v5, "_"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x2

    if-eq v6, v7, :cond_3

    goto :goto_1

    :cond_3
    aget-object v6, v5, v2

    const-wide/16 v7, -0x1

    invoke-static {v6, v7, v8}, Lcom/bytedance/crash/nativecrash/i;->decodeWithCatch(Ljava/lang/String;J)J

    move-result-wide v9

    const/4 v6, 0x1

    aget-object v5, v5, v6

    invoke-static {v5, v7, v8}, Lcom/bytedance/crash/nativecrash/i;->decodeWithCatch(Ljava/lang/String;J)J

    move-result-wide v5

    long-to-int v6, v5

    sget-object v5, Lcom/bytedance/crash/nativecrash/c;->b:Lcom/bytedance/crash/util/t;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v7, Landroid/util/Pair;

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-direct {v7, v8, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v6, v7}, Lcom/bytedance/crash/util/t;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    sget-object v0, Lcom/bytedance/crash/nativecrash/c;->b:Lcom/bytedance/crash/util/t;

    return-object v0
.end method

.method public static getOneExitInfoStr(IJ)Ljava/lang/String;
    .locals 9

    invoke-static {}, Lcom/bytedance/crash/nativecrash/c;->getAllExitInfo()Lcom/bytedance/crash/util/t;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/util/t;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "exit_info/"

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long/2addr v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    const-wide/16 v6, 0xbb8

    cmp-long v8, v4, v6

    if-gez v8, :cond_0

    new-instance p1, Ljava/io/File;

    sget-object p2, Lcom/bytedance/crash/nativecrash/i;->b:Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object p1, v0

    :goto_0
    if-nez p1, :cond_2

    new-instance p1, Ljava/io/File;

    sget-object p2, Lcom/bytedance/crash/nativecrash/i;->b:Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Pair;

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_2
    :try_start_0
    invoke-static {p1}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-object v0
.end method
