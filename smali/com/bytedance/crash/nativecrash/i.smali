.class public Lcom/bytedance/crash/nativecrash/i;
.super Ljava/lang/Object;
.source "TerminateMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/nativecrash/i$a;
    }
.end annotation


# static fields
.field public static final EXIT_INFO_PATH:Ljava/lang/String; = "exit_info"

.field public static final FILE_APP_START_TIME:Ljava/lang/String; = "app_start_time"

.field public static final HAS_JAVA_CRASH:Ljava/lang/String; = "hasJavaCrash"

.field public static final HAS_KILL_INFO:Ljava/lang/String; = "has_kill_info"

.field public static final HAS_NATIVE_CRASH:Ljava/lang/String; = "hasNativeCrash"

.field public static final KILL_INFO_PATH:Ljava/lang/String; = "kill_info"

.field static a:Ljava/io/File; = null

.field static b:Ljava/io/File; = null

.field static c:Ljava/io/File; = null

.field private static d:Z = false

.field private static final e:Ljava/lang/String; = "pid_tid"

.field private static final f:I = 0x5

.field private static final g:I = 0x5

.field private static final h:I = 0x3e8

.field private static i:Ljava/util/LinkedList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/crash/nativecrash/i$a;",
            ">;"
        }
    .end annotation
.end field

.field private static j:Lcom/bytedance/crash/util/t; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/crash/util/t<",
            "Ljava/lang/Integer;",
            "Lcom/bytedance/crash/nativecrash/i$a;",
            ">;"
        }
    .end annotation
.end field

.field private static k:Z = false

.field private static l:Z = false

.field private static m:Ljava/util/concurrent/ConcurrentLinkedQueue; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lcom/bytedance/crash/IExitReasonCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile n:Z = false

.field private static o:Z = false

.field private static final p:Ljava/lang/Object;

.field public static final q:Ljava/lang/String; = "hashAnrCrash"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Lcom/bytedance/crash/nativecrash/i;->m:Ljava/util/concurrent/ConcurrentLinkedQueue;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/bytedance/crash/nativecrash/i;->n:Z

    sput-boolean v0, Lcom/bytedance/crash/nativecrash/i;->o:Z

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/bytedance/crash/nativecrash/i;->p:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a([Ljava/lang/String;)I
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    array-length v1, p0

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x5

    invoke-static {v1}, Lcom/bytedance/crash/runtime/b;->getKillHistoryLimit(I)I

    move-result v1

    array-length v2, p0

    if-le v2, v1, :cond_2

    invoke-static {p0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    :goto_0
    array-length v2, p0

    sub-int/2addr v2, v1

    if-ge v0, v2, :cond_1

    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/bytedance/crash/nativecrash/i;->c:Ljava/io/File;

    aget-object v4, p0, v0

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    array-length p0, p0

    sub-int/2addr p0, v1

    return p0

    :cond_2
    :goto_1
    return v0
.end method

.method private static a(Ljava/io/File;)J
    .locals 2

    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "app_start_time"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/bytedance/crash/nativecrash/i;->decodeWithCatch(Ljava/lang/String;J)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method private static a(JLjava/io/File;Ljava/lang/String;)Lcom/bytedance/crash/nativecrash/i$a;
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p3}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    sub-long/2addr p0, v1

    const-wide/16 v3, 0x3e8

    cmp-long p3, p0, v3

    if-gez p3, :cond_0

    return-object v0

    :cond_0
    new-instance p0, Ljava/io/File;

    const-string p1, "info.txt"

    invoke-direct {p0, p2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_1
    new-instance p1, Lcom/bytedance/crash/nativecrash/i$a;

    invoke-direct {p1, p2, p0, v1, v2}, Lcom/bytedance/crash/nativecrash/i$a;-><init>(Ljava/io/File;Ljava/io/File;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p1

    :catchall_0
    invoke-static {p2}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-object v0

    :catchall_1
    invoke-static {p2}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-object v0
.end method

.method static a(Landroid/app/ApplicationExitInfo;)Ljava/io/File;
    .locals 5

    sget-object v0, Lcom/bytedance/crash/nativecrash/i;->j:Lcom/bytedance/crash/util/t;

    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getPid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/util/t;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/crash/nativecrash/i$a;

    iget-object p0, p0, Lcom/bytedance/crash/nativecrash/i$a;->i:Ljava/io/File;

    goto :goto_2

    :cond_1
    :goto_0
    new-instance v0, Ljava/io/File;

    sget-object v2, Lcom/bytedance/crash/nativecrash/i;->c:Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    new-instance v2, Ljava/io/File;

    const-string v3, "info.txt"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getPid()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " 0 0 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getProcessName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    invoke-static {v1}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V

    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v0, v3}, Lcom/bytedance/crash/nativecrash/i;->a(JLjava/io/File;Ljava/lang/String;)Lcom/bytedance/crash/nativecrash/i$a;

    move-result-object v1

    sget-object v2, Lcom/bytedance/crash/nativecrash/i;->j:Lcom/bytedance/crash/util/t;

    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getPid()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v2, p0, v1}, Lcom/bytedance/crash/util/t;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object p0, Lcom/bytedance/crash/nativecrash/i;->i:Ljava/util/LinkedList;

    invoke-virtual {p0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    move-object p0, v0

    :goto_2
    return-object p0
.end method

.method private static a(ILjava/io/File;Lcom/bytedance/crash/nativecrash/i$a;Ljava/io/File;)V
    .locals 5

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/bytedance/crash/nativecrash/i$3;

    invoke-direct {v2, v1}, Lcom/bytedance/crash/nativecrash/i$3;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v2}, Lcom/bytedance/crash/upload/d;->scanJavaCrashlog(Ljava/util/HashMap;Ljava/io/FilenameFilter;)V

    new-instance v2, Lcom/bytedance/crash/nativecrash/i$4;

    invoke-direct {v2, v1}, Lcom/bytedance/crash/nativecrash/i$4;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v2}, Lcom/bytedance/crash/upload/d;->scanNativeCrashlog(Ljava/util/HashMap;Ljava/io/FilenameFilter;)V

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/upload/d$b;

    iget v2, v1, Lcom/bytedance/crash/upload/d$b;->mPid:I

    if-eq v2, p0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, v1, Lcom/bytedance/crash/upload/d$b;->mJavaCrashFiles:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    const/4 v0, 0x0

    const-string v2, "has_kill_info"

    if-nez p0, :cond_1

    new-instance p0, Ljava/io/File;

    const-string v3, "hasJavaCrash"

    invoke-direct {p0, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/bytedance/crash/util/m;->tryCreateNewFile(Ljava/io/File;)V

    if-eqz p2, :cond_1

    new-instance p0, Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/bytedance/crash/util/m;->tryCreateNewFile(Ljava/io/File;)V

    iget-object p0, v1, Lcom/bytedance/crash/upload/d$b;->mJavaCrashFiles:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/crash/upload/d$a;

    :try_start_0
    new-instance v4, Ljava/io/File;

    iget-object v3, v3, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    invoke-direct {v4, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3, v0}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    goto :goto_1

    :cond_1
    iget-object p0, v1, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_2

    new-instance p0, Ljava/io/File;

    const-string v3, "hasNativeCrash"

    invoke-direct {p0, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/bytedance/crash/util/m;->tryCreateNewFile(Ljava/io/File;)V

    if-eqz p2, :cond_2

    new-instance p0, Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/bytedance/crash/util/m;->tryCreateNewFile(Ljava/io/File;)V

    iget-object p0, v1, Lcom/bytedance/crash/upload/d$b;->mNativeCrashFile:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/crash/upload/d$a;

    :try_start_1
    new-instance p2, Ljava/io/File;

    iget-object p1, p1, Lcom/bytedance/crash/upload/d$a;->mCrashFile:Ljava/io/File;

    invoke-direct {p2, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, v0}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    nop

    goto :goto_2

    :cond_2
    return-void
.end method

.method public static a(ILjava/lang/String;)V
    .locals 10

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "process "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " is killed"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "KillInfo TermianteMonitor"

    invoke-static {v1, v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/bytedance/crash/nativecrash/i;->b:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "proc/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v0}, Lcom/bytedance/crash/nativecrash/i;->a(Ljava/io/File;)J

    move-result-wide v1

    const/4 v3, 0x0

    if-nez p1, :cond_0

    move-object v6, v3

    goto :goto_0

    :cond_0
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_0
    if-eqz p1, :cond_1

    :try_start_0
    new-instance v7, Lcom/bytedance/crash/nativecrash/i$a;

    invoke-direct {v7, v3, v6, v4, v5}, Lcom/bytedance/crash/nativecrash/i$a;-><init>(Ljava/io/File;Ljava/io/File;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    new-instance v3, Ljava/io/File;

    const-string v8, "has_kill_info"

    invoke-direct {v3, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3}, Lcom/bytedance/crash/util/m;->tryCreateNewFile(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v3

    goto :goto_1

    :catchall_1
    move-exception v7

    move-object v9, v7

    move-object v7, v3

    move-object v3, v9

    :goto_1
    invoke-static {v3}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_1
    move-object v7, v3

    :goto_2
    invoke-static {p0, v0, v7, v6}, Lcom/bytedance/crash/nativecrash/i;->a(ILjava/io/File;Lcom/bytedance/crash/nativecrash/i$a;Ljava/io/File;)V

    invoke-static {v0}, Lcom/bytedance/crash/anr/k;->a(Ljava/io/File;)Z

    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/runtime/p;->addPidFile(Ljava/io/File;J)V

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableKillHistoryErr()Z

    move-result v8

    if-eqz p1, :cond_2

    if-eqz v7, :cond_2

    if-eqz v8, :cond_2

    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    const-string p0, "onFindOneDied"

    move-object v2, v7

    move-object v6, v0

    move-object v7, p0

    invoke-static/range {v2 .. v8}, Lcom/bytedance/crash/nativecrash/i;->b(Lcom/bytedance/crash/nativecrash/i$a;Ljava/io/File;JLjava/io/File;Ljava/lang/String;Z)V

    :cond_2
    invoke-static {v0}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void
.end method

.method static synthetic a(Lcom/bytedance/crash/nativecrash/i$a;Ljava/io/File;JLjava/io/File;Ljava/lang/String;Z)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/bytedance/crash/nativecrash/i;->b(Lcom/bytedance/crash/nativecrash/i$a;Ljava/io/File;JLjava/io/File;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic a()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/i;->o:Z

    return v0
.end method

.method static synthetic a(Z)Z
    .locals 0

    sput-boolean p0, Lcom/bytedance/crash/nativecrash/i;->o:Z

    return p0
.end method

.method static synthetic b()V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->c()V

    return-void
.end method

.method static b(Landroid/app/ApplicationExitInfo;)V
    .locals 4

    :try_start_0
    sget-object v0, Lcom/bytedance/crash/nativecrash/i;->m:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/IExitReasonCallback;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-interface {v1, p0}, Lcom/bytedance/crash/IExitReasonCallback;->findOneExitReason(Landroid/app/ApplicationExitInfo;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    const-string v3, "NPTH_CATCH"

    invoke-virtual {v2, v3, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    :cond_0
    return-void
.end method

.method private static b(Lcom/bytedance/crash/nativecrash/i$a;Ljava/io/File;JLjava/io/File;Ljava/lang/String;Z)V
    .locals 7

    const-string p5, "true"

    new-instance v0, Ljava/lang/StackTraceElement;

    const-string p6, "a"

    const/4 v1, 0x1

    const-string v2, "A"

    invoke-direct {v0, v2, p6, p6, v1}, Ljava/lang/StackTraceElement;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "DiedProcess.unknownReason: please see logcat or oncall.\n"

    const-string v2, "PROCESS_DIED"

    const-string v3, "unknown"

    const/4 v4, 0x1

    const-string v5, "PROCESS_DIED"

    const-string v6, "PROCESS_DIED"

    invoke-static/range {v0 .. v6}, Lcom/bytedance/crash/entity/d;->wrapEnsure(Ljava/lang/StackTraceElement;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/d;

    move-result-object p6

    const-string v0, "crash_time"

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p6, v0, v1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "timestamp"

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p6, v0, v1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "process_name"

    iget-object v1, p0, Lcom/bytedance/crash/nativecrash/i$a;->g:Ljava/lang/String;

    invoke-virtual {p6, v0, v1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    iget-wide v0, p0, Lcom/bytedance/crash/nativecrash/i$a;->e:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "app_start_time"

    invoke-virtual {p6, v1, v0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    iget-wide v0, p0, Lcom/bytedance/crash/nativecrash/i$a;->f:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "last_alive_time"

    invoke-virtual {p6, v1, v0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    iget-wide v0, p0, Lcom/bytedance/crash/nativecrash/i$a;->d:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "pid"

    invoke-virtual {p6, v1, v0}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/bytedance/crash/nativecrash/i$a;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v3, 0xa

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/crash/nativecrash/i$a$a;

    const-string v4, "pid:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v2, Lcom/bytedance/crash/nativecrash/i$a$a;->a:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " process:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v2, Lcom/bytedance/crash/nativecrash/i$a$a;->d:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " alive_time:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v2, Lcom/bytedance/crash/nativecrash/i$a$a;->b:J

    sub-long v4, p2, v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " last_alive_time:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v2, Lcom/bytedance/crash/nativecrash/i$a$a;->c:J

    sub-long v4, p2, v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-wide v2, v2, Lcom/bytedance/crash/nativecrash/i$a$a;->a:J

    long-to-int v3, v2

    invoke-static {v3, p2, p3}, Lcom/bytedance/crash/nativecrash/c;->getOneExitInfoStr(IJ)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {p6}, Lcom/bytedance/crash/entity/d;->getJson()Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/bytedance/crash/util/c;->filterExitReason(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-static {}, Lcom/bytedance/crash/util/c;->a()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    invoke-static {}, Lcom/bytedance/crash/util/c;->b()Ljava/lang/String;

    move-result-object v3

    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_2

    const-string v4, "USER REQUESTED"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    return-void

    :cond_2
    if-eqz v3, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_3
    const-string v2, "died_processes invalid"

    :goto_1
    const-string v3, "stack"

    invoke-virtual {p6, v3, v2}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_0

    :cond_4
    :try_start_0
    invoke-static {p1}, Lcom/bytedance/crash/runtime/j;->getLogcatFromNative(Ljava/io/File;)Lorg/json/JSONArray;

    move-result-object v1

    const-string v2, "logcat"

    invoke-virtual {p6, v2, v1}, Lcom/bytedance/crash/entity/d;->put(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1}, Lcom/bytedance/crash/util/q;->isEmpty(Lorg/json/JSONArray;)Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-le v1, v3, :cond_5

    const-string v1, "has_logcat"

    invoke-virtual {p6, v1, p5}, Lcom/bytedance/crash/entity/d;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    nop

    :cond_5
    :goto_2
    if-eqz p4, :cond_6

    :try_start_1
    new-instance v1, Ljava/io/File;

    const-string v2, "procHistory.txt"

    invoke-direct {v1, p4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object p4
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    :cond_6
    const/4 p4, 0x0

    :goto_3
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_8

    :try_start_2
    iget-object v1, p0, Lcom/bytedance/crash/nativecrash/i$a;->g:Ljava/lang/String;

    iget-wide v2, p0, Lcom/bytedance/crash/nativecrash/i$a;->a:J

    invoke-static {v1, v2, v3}, Lcom/bytedance/crash/runtime/p;->processTrackFile(Ljava/lang/String;J)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x7800

    cmp-long v6, v2, v4

    if-lez v6, :cond_7

    sub-long/2addr v2, v4

    goto :goto_4

    :cond_7
    const-wide/16 v2, -0x1

    :goto_4
    invoke-static {v1, v2, v3}, Lcom/bytedance/crash/util/m;->readFile(Ljava/io/File;J)Ljava/lang/String;

    move-result-object p4
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    :cond_8
    const-string v1, "activity_track"

    invoke-virtual {p6, v1, p4}, Lcom/bytedance/crash/entity/d;->addCustom(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    invoke-static {}, Lcom/bytedance/crash/alog/a;->getInstance()Lcom/bytedance/crash/alog/a;

    move-result-object p4

    iget-object v1, p0, Lcom/bytedance/crash/nativecrash/i$a;->b:Ljava/lang/String;

    invoke-virtual {p4, p2, p3, v1}, Lcom/bytedance/crash/alog/a;->collectAlog(JLjava/lang/String;)Ljava/util/List;

    move-result-object p4

    iget-object p0, p0, Lcom/bytedance/crash/nativecrash/i$a;->b:Ljava/lang/String;

    invoke-static {p4, p0}, Lcom/bytedance/crash/alog/a;->uploadAlog(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    const-string p0, "may_has_alog"

    invoke-virtual {p6, p0, p5}, Lcom/bytedance/crash/entity/d;->addFilter(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p4, "upload "

    invoke-direct {p0, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p4, "KillInfo "

    invoke-static {p4, p0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;)V

    :try_start_3
    sget-object p0, Lcom/bytedance/crash/entity/c;->DEFAULT_TOKEN:Ljava/lang/Object;

    invoke-static {p6, p0, p2, p3, p1}, Lcom/bytedance/crash/upload/j;->a(Lcom/bytedance/crash/entity/d;Ljava/lang/Object;JLjava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    invoke-static {p1}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    return-void
.end method

.method public static beWorker()V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/i;->l:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/nativecrash/i;->l:Z

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->c()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/anr/e;->shouldEnableNewAnr()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/bytedance/crash/nativecrash/i;->b:Ljava/io/File;

    invoke-static {v0}, Lcom/bytedance/crash/anr/k;->startAnrInfoMonitor(Ljava/io/File;)V

    :cond_1
    return-void
.end method

.method private static c()V
    .locals 6

    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/bytedance/crash/constants/a;->KILL_HISTORY_DIR:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/bytedance/crash/nativecrash/i;->b:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/bytedance/crash/nativecrash/i;->b:Ljava/io/File;

    const-string v2, "kill_info"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lcom/bytedance/crash/nativecrash/i;->c:Ljava/io/File;

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/bytedance/crash/nativecrash/i;->b:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "proc/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lcom/bytedance/crash/nativecrash/i;->a:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v2, "cmd"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V

    new-instance v1, Ljava/io/File;

    const-string v2, "app_start_time"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v3}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :catchall_0
    :goto_0
    return-void
.end method

.method private static declared-synchronized d()V
    .locals 4

    const-class v0, Lcom/bytedance/crash/nativecrash/i;

    monitor-enter v0

    :try_start_0
    const-string v1, "start child monitor"

    invoke-static {v1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    new-instance v1, Lcom/bytedance/crash/nativecrash/i$1;

    invoke-direct {v1}, Lcom/bytedance/crash/nativecrash/i$1;-><init>()V

    new-instance v2, Ljava/lang/Thread;

    const-string v3, "monitor-terminal"

    invoke-direct {v2, v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static decodeWithCatch(Ljava/lang/String;J)J
    .locals 0

    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->decode(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide p0

    :catchall_0
    return-wide p1
.end method

.method private static e()Ljava/util/LinkedList;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/LinkedList<",
            "Lcom/bytedance/crash/nativecrash/i$a;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/crash/nativecrash/i;->i:Ljava/util/LinkedList;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lcom/bytedance/crash/nativecrash/i;->i:Ljava/util/LinkedList;

    new-instance v0, Lcom/bytedance/crash/util/t;

    invoke-direct {v0}, Lcom/bytedance/crash/util/t;-><init>()V

    sput-object v0, Lcom/bytedance/crash/nativecrash/i;->j:Lcom/bytedance/crash/util/t;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-object v2, Lcom/bytedance/crash/nativecrash/i;->c:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    sget-object v0, Lcom/bytedance/crash/nativecrash/i;->i:Ljava/util/LinkedList;

    return-object v0

    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_6

    array-length v4, v3

    if-nez v4, :cond_2

    goto :goto_3

    :cond_2
    invoke-static {v3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    invoke-static {v3}, Lcom/bytedance/crash/nativecrash/i;->a([Ljava/lang/String;)I

    move-result v4

    move v5, v4

    :goto_0
    array-length v6, v3

    if-ge v5, v6, :cond_5

    add-int/lit8 v6, v4, 0x5

    if-ge v5, v6, :cond_5

    aget-object v6, v3, v5

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1, v7, v6}, Lcom/bytedance/crash/nativecrash/i;->a(JLjava/io/File;Ljava/lang/String;)Lcom/bytedance/crash/nativecrash/i$a;

    move-result-object v6

    if-nez v6, :cond_3

    invoke-static {v7}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z

    goto :goto_2

    :cond_3
    sget-object v7, Lcom/bytedance/crash/nativecrash/i;->i:Ljava/util/LinkedList;

    invoke-virtual {v7, v6}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    iget-object v7, v6, Lcom/bytedance/crash/nativecrash/i$a;->c:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/bytedance/crash/nativecrash/i$a$a;

    sget-object v9, Lcom/bytedance/crash/nativecrash/i;->j:Lcom/bytedance/crash/util/t;

    iget-wide v10, v8, Lcom/bytedance/crash/nativecrash/i$a$a;->a:J

    long-to-int v8, v10

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v9, v8, v6}, Lcom/bytedance/crash/util/t;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    :cond_4
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_5
    sget-object v0, Lcom/bytedance/crash/nativecrash/i;->i:Ljava/util/LinkedList;

    return-object v0

    :cond_6
    :goto_3
    sget-object v0, Lcom/bytedance/crash/nativecrash/i;->i:Ljava/util/LinkedList;

    return-object v0
.end method

.method private static f()[Ljava/io/File;
    .locals 3

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/bytedance/crash/nativecrash/i;->b:Ljava/io/File;

    const-string v2, "proc/"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public static forceUploadAll()V
    .locals 1

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/bytedance/crash/nativecrash/i;->uploadAll(Z)V

    return-void
.end method

.method public static g()V
    .locals 9

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/i;->n:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/bytedance/crash/nativecrash/i;->p:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/crash/nativecrash/i;->n:Z

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    :cond_1
    const/4 v1, 0x1

    sput-boolean v1, Lcom/bytedance/crash/nativecrash/i;->n:Z

    const-string v1, "TermianteMonitor"

    const-string v2, "processStart try clear all"

    invoke-static {v1, v2}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->f()[Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_2

    monitor-exit v0

    return-void

    :cond_2
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-wide/16 v5, -0x1

    invoke-static {v4, v5, v6}, Lcom/bytedance/crash/nativecrash/i;->decodeWithCatch(Ljava/lang/String;J)J

    move-result-wide v7

    cmp-long v4, v7, v5

    if-eqz v4, :cond_3

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v4

    int-to-long v4, v4

    cmp-long v6, v7, v4

    if-eqz v6, :cond_3

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v4

    long-to-int v5, v7

    invoke-virtual {v4, v5}, Lcom/bytedance/crash/util/NativeTools;->pidExists(I)Z

    move-result v4

    if-nez v4, :cond_3

    const/4 v4, 0x0

    invoke-static {v5, v4}, Lcom/bytedance/crash/nativecrash/i;->a(ILjava/lang/String;)V

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method public static getAlivePids()Lorg/json/JSONArray;
    .locals 10

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->f()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4

    array-length v1, v0

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-wide/16 v6, -0x1

    invoke-static {v5, v6, v7}, Lcom/bytedance/crash/nativecrash/i;->decodeWithCatch(Ljava/lang/String;J)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-gez v9, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v7

    long-to-int v8, v5

    invoke-virtual {v7, v8}, Lcom/bytedance/crash/util/NativeTools;->pidExists(I)Z

    move-result v7

    if-eqz v7, :cond_2

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "pid"

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v7, v8, v5}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v4}, Lcom/bytedance/crash/nativecrash/i;->a(Ljava/io/File;)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const-string v5, "start_time"

    invoke-static {v7, v5, v4}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-object v1

    :cond_4
    :goto_2
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getPidsFiles(Lorg/json/JSONArray;)Lcom/bytedance/crash/util/m$b;
    .locals 10

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->g()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_5

    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    const-string v5, "pid"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    const-string v6, "start_time"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    if-lez v5, :cond_4

    const-wide/16 v8, 0x0

    cmp-long v4, v6, v8

    if-gtz v4, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {v5, v6, v7}, Lcom/bytedance/crash/runtime/p;->findPidFile(IJ)Ljava/io/File;

    move-result-object v4

    if-nez v4, :cond_3

    new-instance v4, Ljava/io/File;

    sget-object v6, Lcom/bytedance/crash/nativecrash/i;->b:Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "proc/"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v6, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_3

    move-object v4, v0

    :cond_3
    if-eqz v4, :cond_4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_6

    return-object v0

    :cond_6
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [Ljava/io/File;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    new-instance v0, Lcom/bytedance/crash/util/m$b;

    invoke-direct {v0, p0, v2}, Lcom/bytedance/crash/util/m$b;-><init>([Ljava/io/File;Z)V

    :cond_7
    :goto_2
    return-object v0
.end method

.method public static getProcDir()Ljava/io/File;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/nativecrash/i;->a:Ljava/io/File;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->c()V

    :cond_0
    sget-object v0, Lcom/bytedance/crash/nativecrash/i;->a:Ljava/io/File;

    return-object v0
.end method

.method public static isAllWorker()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/i;->o:Z

    return v0
.end method

.method public static isWorker()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/i;->l:Z

    return v0
.end method

.method public static registerExitReasonCallback(Lcom/bytedance/crash/IExitReasonCallback;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/nativecrash/i;->m:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static startMonitor(Landroid/content/Context;)V
    .locals 0

    sget-boolean p0, Lcom/bytedance/crash/nativecrash/i;->d:Z

    if-eqz p0, :cond_0

    return-void

    :cond_0
    const/4 p0, 0x1

    sput-boolean p0, Lcom/bytedance/crash/nativecrash/i;->d:Z

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->disableKillHistory()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->c()V

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->d()V

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/anr/e;->shouldEnableNewAnr()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->disableKillHistory()Z

    move-result p0

    if-nez p0, :cond_2

    sget-object p0, Lcom/bytedance/crash/nativecrash/i;->b:Ljava/io/File;

    invoke-static {p0}, Lcom/bytedance/crash/anr/k;->startAnrObserver(Ljava/io/File;)V

    :cond_2
    return-void
.end method

.method public static uploadAll(Z)V
    .locals 3

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopUpload()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isStopEnsure()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-boolean v0, Lcom/bytedance/crash/nativecrash/i;->k:Z

    if-eqz v0, :cond_1

    if-nez p0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/nativecrash/i;->k:Z

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->e()Ljava/util/LinkedList;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/nativecrash/c;->a()V

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v1

    new-instance v2, Lcom/bytedance/crash/nativecrash/i$2;

    invoke-direct {v2, p0, v0}, Lcom/bytedance/crash/nativecrash/i$2;-><init>(ZLjava/util/LinkedList;)V

    invoke-virtual {v1, v2}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_0
    return-void
.end method
