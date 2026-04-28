.class public Lcom/bytedance/crash/java/a;
.super Ljava/lang/Object;
.source "CrashCatchDispatcher.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# static fields
.field private static final a:I = 0x3

.field private static b:Lcom/bytedance/crash/java/a; = null

.field private static volatile j:Z = false

.field private static final k:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final l:Ljava/lang/String; = "oom_callback"

.field private static final m:Ljava/lang/String; = "exception_modules"

.field private static final n:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/crash/java/b;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private c:Ljava/lang/Thread$UncaughtExceptionHandler;

.field private d:Lcom/bytedance/crash/java/c;

.field private e:Lcom/bytedance/crash/java/c;

.field private volatile f:I

.field private volatile g:I

.field private final h:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final i:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/bytedance/crash/java/a;->k:Ljava/lang/ThreadLocal;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/bytedance/crash/java/a;->n:Ljava/util/ArrayList;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/java/a;->h:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/crash/java/a;->i:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p0}, Lcom/bytedance/crash/java/a;->a()V

    return-void
.end method

.method private static a(Ljava/lang/Throwable;Ljava/lang/Thread;)I
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/bytedance/crash/java/a;->n:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_0

    :try_start_0
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/crash/java/b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v2, p0, p1}, Lcom/bytedance/crash/java/b;->shouldIgnore(Ljava/lang/Throwable;Ljava/lang/Thread;)I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    or-int/2addr v1, v2

    goto :goto_1

    :catchall_0
    move-exception v2

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v3

    const-string v4, "NPTH_CATCH"

    invoke-virtual {v3, v4, v2}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catchall_1
    :cond_0
    return v1
.end method

.method private a(Ljava/io/File;ZLjava/lang/Throwable;Ljava/lang/String;Ljava/lang/Thread;Z)Ljava/lang/String;
    .locals 6

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    const/4 p4, -0x1

    const/4 v0, 0x1

    const/4 v1, 0x1

    :cond_0
    const-string v2, "retry save files"

    const/4 v3, 0x0

    if-nez v1, :cond_1

    :try_start_0
    invoke-static {v2}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v4

    invoke-virtual {v4, p2}, Lcom/bytedance/crash/util/NativeTools;->lockFile(Ljava/lang/String;)I

    move-result p4
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :goto_0
    const/4 v1, 0x0

    goto :goto_1

    :catch_0
    move-exception v4

    invoke-static {v4}, Lcom/bytedance/crash/util/p;->catchIOException(Ljava/io/IOException;)V

    :goto_1
    if-eqz v1, :cond_2

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_0

    :cond_2
    invoke-static {}, Lcom/bytedance/crash/util/p;->checkInnerSpace()V

    const-string v1, "\n"

    const/4 v4, 0x0

    if-eqz p6, :cond_5

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/bytedance/crash/util/NativeTools;->openFile(Ljava/lang/String;)I

    move-result p6

    if-gez p6, :cond_3

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object p6

    invoke-virtual {p6}, Lcom/bytedance/crash/util/NativeTools;->increaseFdLimit()V

    invoke-virtual {p1, p2}, Lcom/bytedance/crash/util/NativeTools;->openFile(Ljava/lang/String;)I

    move-result p6

    :cond_3
    if-lez p6, :cond_d

    :try_start_1
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p6, p2}, Lcom/bytedance/crash/util/NativeTools;->writeFile(ILjava/lang/String;)I

    invoke-virtual {p1, p6, v1}, Lcom/bytedance/crash/util/NativeTools;->writeFile(ILjava/lang/String;)I

    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p6, p2}, Lcom/bytedance/crash/util/NativeTools;->writeFile(ILjava/lang/String;)I

    invoke-virtual {p1, p6, v1}, Lcom/bytedance/crash/util/NativeTools;->writeFile(ILjava/lang/String;)I

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p6, p2}, Lcom/bytedance/crash/util/NativeTools;->writeFile(ILjava/lang/String;)I

    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_4

    const-string p2, ": "

    invoke-virtual {p1, p6, p2}, Lcom/bytedance/crash/util/NativeTools;->writeFile(ILjava/lang/String;)I

    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p6, p2}, Lcom/bytedance/crash/util/NativeTools;->writeFile(ILjava/lang/String;)I

    :cond_4
    invoke-virtual {p1, p6, v1}, Lcom/bytedance/crash/util/NativeTools;->writeFile(ILjava/lang/String;)I

    invoke-virtual {p5}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p6, p2}, Lcom/bytedance/crash/util/NativeTools;->writeFile(ILjava/lang/String;)I

    invoke-virtual {p1, p6, v1}, Lcom/bytedance/crash/util/NativeTools;->writeFile(ILjava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :try_start_2
    const-string p2, "stack:"

    invoke-virtual {p1, p6, p2}, Lcom/bytedance/crash/util/NativeTools;->writeFile(ILjava/lang/String;)I

    invoke-virtual {p1, p6, v1}, Lcom/bytedance/crash/util/NativeTools;->writeFile(ILjava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :catchall_2
    invoke-static {p3, p6}, Lcom/bytedance/crash/util/ae;->printStackTraceWhenOOM(Ljava/lang/Throwable;I)V

    invoke-virtual {p1, p6}, Lcom/bytedance/crash/util/NativeTools;->closeFile(I)I

    goto/16 :goto_6

    :cond_5
    move-object p6, v4

    const/4 p2, 0x1

    :cond_6
    if-nez p2, :cond_7

    invoke-static {v2}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    :cond_7
    :try_start_3
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    move-object p6, v5

    const/4 p2, 0x0

    goto :goto_2

    :catchall_3
    return-object v4

    :catch_1
    move-exception v5

    invoke-static {v5}, Lcom/bytedance/crash/util/p;->catchIOException(Ljava/io/IOException;)V

    :goto_2
    if-eqz p2, :cond_8

    xor-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    :cond_8
    const p1, 0x8000

    :try_start_4
    invoke-static {p1}, Lcom/bytedance/crash/util/z;->shouldReturn(I)Z

    move-result p1

    if-nez p1, :cond_9

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p6, p1}, Ljava/io/FileOutputStream;->write([B)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p6, p1}, Ljava/io/FileOutputStream;->write([B)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p6, p1}, Ljava/io/FileOutputStream;->write([B)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p6, p1}, Ljava/io/FileOutputStream;->write([B)V

    goto :goto_3

    :cond_9
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "test exception before write stack"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :catch_2
    move-exception p1

    invoke-static {p1}, Lcom/bytedance/crash/util/p;->catchIOException(Ljava/io/IOException;)V

    invoke-static {}, Lcom/bytedance/crash/util/p;->mayNoSpace()Z

    :catchall_4
    :goto_3
    :try_start_5
    const-string p1, "stack:\n"

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p6, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    :catchall_5
    const/16 p1, 0x2000

    :try_start_6
    invoke-static {p1}, Lcom/bytedance/crash/util/z;->shouldReturn(I)Z

    move-result p1

    if-nez p1, :cond_b

    new-instance p1, Ljava/io/PrintStream;

    invoke-direct {p1, p6}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-ne p2, v0, :cond_a

    new-instance p2, Lcom/bytedance/crash/java/a$1;

    invoke-direct {p2, p0}, Lcom/bytedance/crash/java/a$1;-><init>(Lcom/bytedance/crash/java/a;)V

    goto :goto_4

    :cond_a
    new-instance p2, Lcom/bytedance/crash/util/h$a;

    invoke-direct {p2}, Lcom/bytedance/crash/util/h$a;-><init>()V

    :goto_4
    invoke-static {p3, p5, p1, p2}, Lcom/bytedance/crash/util/ae;->printStackTrace(Ljava/lang/Throwable;Ljava/lang/Thread;Ljava/io/PrintStream;Lcom/bytedance/crash/util/h$a;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p6}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    goto :goto_5

    :cond_b
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "test exception npth write stack"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    :catchall_6
    move-exception p1

    const/16 p2, 0x4000

    :try_start_7
    invoke-static {p2}, Lcom/bytedance/crash/util/z;->shouldReturn(I)Z

    move-result p2

    if-nez p2, :cond_c

    new-instance p2, Ljava/io/PrintStream;

    invoke-direct {p2, p6}, Ljava/io/PrintStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {p3, p2}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V

    goto :goto_5

    :cond_c
    new-instance p2, Ljava/lang/RuntimeException;

    const-string p3, "test exception system write stack"

    invoke-direct {p2, p3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    :catchall_7
    move-exception p2

    :try_start_8
    const-string p3, "err:\n"

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p3

    invoke-virtual {p6, p3}, Ljava/io/FileOutputStream;->write([B)V

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p6, p1}, Ljava/io/FileOutputStream;->write([B)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p6, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    :catchall_8
    :goto_5
    invoke-static {p6}, Lcom/bytedance/crash/util/p;->close(Ljava/io/Closeable;)V

    :cond_d
    :goto_6
    if-lez p4, :cond_e

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object p1

    invoke-virtual {p1, p4}, Lcom/bytedance/crash/util/NativeTools;->unlockFile(I)I

    :cond_e
    return-object v4
.end method

.method private a(Ljava/lang/Thread;Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 25

    move-object/from16 v8, p0

    move-object/from16 v15, p1

    move-object/from16 v14, p2

    const-string v0, "[uncaughtException] mLaunchCrashDisposer "

    const-string v13, "[uncaughtException] mLaunchCrashDisposer "

    const-string v9, "[uncaughtException] isLaunchCrash="

    iget v1, v8, Lcom/bytedance/crash/java/a;->f:I

    const/4 v2, 0x3

    const/4 v12, 0x0

    if-lt v1, v2, :cond_0

    const/high16 v1, 0x10000

    invoke-static {v1}, Lcom/bytedance/crash/util/z;->shouldReturn(I)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v12

    :cond_0
    iget v1, v8, Lcom/bytedance/crash/java/a;->f:I

    const/4 v10, 0x1

    add-int/2addr v1, v10

    iput v1, v8, Lcom/bytedance/crash/java/a;->f:I

    iget v1, v8, Lcom/bytedance/crash/java/a;->g:I

    add-int/2addr v1, v10

    iput v1, v8, Lcom/bytedance/crash/java/a;->g:I

    sget-boolean v1, Lcom/bytedance/crash/java/a;->j:Z

    if-eqz v1, :cond_1

    sget-object v1, Lcom/bytedance/crash/java/a;->k:Ljava/lang/ThreadLocal;

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_1
    sput-boolean v10, Lcom/bytedance/crash/java/a;->j:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/bytedance/crash/java/a;->isLaunchCrash(J)Z

    move-result v11

    const/4 v5, 0x0

    :try_start_0
    invoke-static/range {p2 .. p2}, Lcom/bytedance/crash/util/ae;->isOutOfMemoryError(Ljava/lang/Throwable;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_2

    :try_start_1
    invoke-static/range {p2 .. p2}, Lcom/bytedance/crash/util/ae;->isJavaOutOfMemoryError(Ljava/lang/Throwable;)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :catchall_0
    nop

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_0
    move v4, v1

    move/from16 v19, v2

    goto :goto_2

    :catchall_1
    nop

    const/4 v1, 0x0

    :goto_1
    move v4, v1

    const/16 v19, 0x0

    :goto_2
    if-eqz v11, :cond_3

    :try_start_2
    sget-object v1, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception v0

    move-wide/from16 v23, v6

    move v4, v11

    move-object/from16 v20, v12

    move-object v9, v14

    move-object v7, v15

    :goto_3
    const/4 v1, 0x1

    goto/16 :goto_16

    :cond_3
    :try_start_3
    sget-object v1, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    :goto_4
    invoke-static {v6, v7, v1, v4, v5}, Lcom/bytedance/crash/NpthBus;->getUUID(JLcom/bytedance/crash/CrashType;ZZ)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v3}, Lcom/bytedance/crash/java/a;->addCrashUUID(Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/u;->getJavaCrashLogPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    const-string v5, "logEventStack"

    invoke-direct {v1, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_d

    move-object/from16 v17, v1

    move-object/from16 v1, p0

    move-object v5, v2

    move-object/from16 v2, v17

    move-object/from16 v18, v3

    move v3, v4

    move v10, v4

    move-object/from16 v4, p2

    move-object/from16 v16, v5

    move-object/from16 v5, v18

    move-wide/from16 v22, v6

    move-object/from16 v6, p1

    move/from16 v7, v19

    :try_start_4
    invoke-direct/range {v1 .. v7}, Lcom/bytedance/crash/java/a;->a(Ljava/io/File;ZLjava/lang/Throwable;Ljava/lang/String;Ljava/lang/Thread;Z)Ljava/lang/String;

    move-result-object v7

    if-eqz v11, :cond_4

    sget-object v1, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    goto :goto_5

    :cond_4
    sget-object v1, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    :goto_5
    invoke-static {v12, v1}, Lcom/bytedance/crash/upload/t;->a(Ljava/lang/String;Lcom/bytedance/crash/CrashType;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/m;->a(Ljava/lang/String;)V

    :cond_5
    invoke-static {}, Lcom/bytedance/crash/util/p;->mayNoSpace()Z

    move-result v1

    if-eqz v1, :cond_7

    if-eqz v11, :cond_6

    sget-object v1, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    goto :goto_6

    :cond_6
    sget-object v1, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_c

    :goto_6
    move-wide/from16 v5, v22

    const/4 v2, 0x0

    :try_start_5
    invoke-static {v5, v6, v1, v10, v2}, Lcom/bytedance/crash/NpthBus;->getUUID(JLcom/bytedance/crash/CrashType;ZZ)Ljava/lang/String;

    move-result-object v3

    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/crash/util/u;->getJavaCrashLogPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    invoke-direct {v1, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual/range {v17 .. v17}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    new-instance v4, Ljava/io/File;

    const-string v2, "logEventStack"

    invoke-direct {v4, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v1, v4

    goto :goto_7

    :cond_7
    move-wide/from16 v5, v22

    move-object/from16 v1, v17

    move-object/from16 v3, v18

    :goto_7
    invoke-static {v14, v15}, Lcom/bytedance/crash/java/a;->a(Ljava/lang/Throwable;Ljava/lang/Thread;)I

    move-result v2

    const/4 v4, 0x1

    and-int/2addr v2, v4

    if-nez v2, :cond_9

    if-eqz v7, :cond_8

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getConfigManager()Lcom/bytedance/crash/runtime/ConfigManager;

    move-result-object v2

    invoke-virtual {v2, v7}, Lcom/bytedance/crash/runtime/ConfigManager;->isCrashIgnored(Ljava/lang/String;)Z

    move-result v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_b

    if-eqz v2, :cond_8

    goto :goto_8

    :cond_8
    move-object/from16 v2, v16

    const/16 v22, 0x0

    goto :goto_9

    :cond_9
    :goto_8
    move-object/from16 v2, v16

    const/16 v22, 0x1

    :goto_9
    :try_start_6
    invoke-static {v14, v15, v2}, Lcom/bytedance/crash/entity/c;->onJavaCrash(Ljava/lang/Throwable;Ljava/lang/Thread;Ljava/io/File;)Lorg/json/JSONArray;

    move-result-object v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_a

    if-nez v2, :cond_a

    const/4 v2, 0x1

    goto :goto_a

    :cond_a
    const/4 v2, 0x0

    :goto_a
    if-nez v2, :cond_c

    if-eqz v22, :cond_b

    goto :goto_b

    :cond_b
    move-object/from16 v17, v1

    move-object/from16 v16, v3

    goto :goto_d

    :cond_c
    :goto_b
    if-eqz v11, :cond_d

    :try_start_7
    sget-object v2, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_c

    :catchall_3
    move-exception v0

    move-wide/from16 v23, v5

    move v4, v11

    move-object/from16 v20, v12

    move-object v9, v14

    move-object v7, v15

    move/from16 v5, v22

    goto/16 :goto_3

    :cond_d
    :try_start_8
    sget-object v2, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    :goto_c
    const/4 v3, 0x1

    invoke-static {v5, v6, v2, v10, v3}, Lcom/bytedance/crash/NpthBus;->getUUID(JLcom/bytedance/crash/CrashType;ZZ)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/crash/util/u;->getJavaCrashLogPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    new-instance v1, Ljava/io/File;

    const-string v4, "logEventStack"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v17, v1

    move-object/from16 v16, v2

    :goto_d
    invoke-static {}, Lcom/bytedance/crash/util/i;->doAllNativeDumps()V

    invoke-static {}, Lcom/bytedance/crash/upload/d;->getInst()Lcom/bytedance/crash/upload/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/upload/d;->forceUploadWhenCrash()V

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/crash/java/a;->d()Z

    move-result v21
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_a

    if-eqz v19, :cond_e

    if-eqz v21, :cond_e

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move v4, v11

    move-wide/from16 v23, v5

    :try_start_9
    invoke-direct/range {v1 .. v6}, Lcom/bytedance/crash/java/a;->a(Ljava/lang/Thread;Ljava/lang/Throwable;ZJ)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_e

    :catchall_4
    move-exception v0

    move v4, v11

    move-object/from16 v20, v12

    move-object v9, v14

    move-object v7, v15

    move/from16 v5, v22

    const/4 v1, 0x1

    goto/16 :goto_17

    :cond_e
    move-wide/from16 v23, v5

    :goto_e
    const/4 v1, 0x1

    :try_start_a
    invoke-static {v1}, Lcom/bytedance/crash/util/z;->shouldReturn(I)Z

    move-result v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    if-eqz v2, :cond_11

    if-nez v22, :cond_10

    if-eqz v19, :cond_f

    if-nez v21, :cond_f

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move v4, v11

    move-wide/from16 v5, v23

    :try_start_b
    invoke-direct/range {v1 .. v6}, Lcom/bytedance/crash/java/a;->a(Ljava/lang/Thread;Ljava/lang/Throwable;ZJ)V

    :cond_f
    invoke-direct/range {p0 .. p0}, Lcom/bytedance/crash/java/a;->c()V

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/crash/java/a;->b()V

    invoke-direct/range {p0 .. p2}, Lcom/bytedance/crash/java/a;->c(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    :catchall_5
    return-object v12

    :cond_10
    monitor-enter p0

    :try_start_c
    iget v0, v8, Lcom/bytedance/crash/java/a;->g:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, v8, Lcom/bytedance/crash/java/a;->g:I

    iget v0, v8, Lcom/bytedance/crash/java/a;->f:I

    sub-int/2addr v0, v1

    iput v0, v8, Lcom/bytedance/crash/java/a;->f:I

    monitor-exit p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    invoke-static {v14, v15}, Lcom/bytedance/crash/java/a;->b(Ljava/lang/Throwable;Ljava/lang/Thread;)Ljava/lang/Throwable;

    move-result-object v0

    return-object v0

    :catchall_6
    move-exception v0

    :try_start_d
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    throw v0

    :cond_11
    const/4 v1, 0x1

    if-eqz v11, :cond_12

    :try_start_e
    sget-object v2, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    goto :goto_f

    :cond_12
    sget-object v2, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    :goto_f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/alog/a;->getInstance()Lcom/bytedance/crash/alog/a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/crash/alog/a;->flushData()V

    invoke-direct/range {p0 .. p2}, Lcom/bytedance/crash/java/a;->b(Ljava/lang/Thread;Ljava/lang/Throwable;)Z

    move-result v2

    if-eqz v2, :cond_13

    iget-object v3, v8, Lcom/bytedance/crash/java/a;->d:Lcom/bytedance/crash/java/c;

    if-eqz v3, :cond_13

    if-eqz v11, :cond_13

    invoke-interface {v3, v14}, Lcom/bytedance/crash/java/c;->needDisposeException(Ljava/lang/Throwable;)Z

    move-result v3

    if-eqz v3, :cond_13

    iget-object v9, v8, Lcom/bytedance/crash/java/a;->d:Lcom/bytedance/crash/java/c;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    const/16 v18, 0x0

    move v4, v11

    move-wide/from16 v10, v23

    move-object/from16 v20, v12

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move-object v5, v14

    move-object/from16 v14, v16

    move-object v6, v15

    move-object/from16 v15, v17

    move-object/from16 v16, v7

    move/from16 v17, v22

    :try_start_f
    invoke-interface/range {v9 .. v18}, Lcom/bytedance/crash/java/c;->a(JLjava/lang/Thread;Ljava/lang/Throwable;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;ZZ)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    goto :goto_10

    :cond_13
    move v4, v11

    move-object/from16 v20, v12

    move-object v5, v14

    move-object v6, v15

    if-eqz v2, :cond_14

    iget-object v0, v8, Lcom/bytedance/crash/java/a;->e:Lcom/bytedance/crash/java/c;

    if-eqz v0, :cond_14

    invoke-interface {v0, v5}, Lcom/bytedance/crash/java/c;->needDisposeException(Ljava/lang/Throwable;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v9, v8, Lcom/bytedance/crash/java/a;->e:Lcom/bytedance/crash/java/c;

    const/16 v18, 0x0

    move-wide/from16 v10, v23

    move-object/from16 v12, p1

    move-object v0, v13

    move-object/from16 v13, p2

    move-object/from16 v14, v16

    move-object/from16 v15, v17

    move-object/from16 v16, v7

    move/from16 v17, v22

    invoke-interface/range {v9 .. v18}, Lcom/bytedance/crash/java/c;->a(JLjava/lang/Thread;Ljava/lang/Throwable;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;ZZ)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    goto :goto_10

    :catchall_7
    move-exception v0

    move-object v9, v5

    move-object v7, v6

    goto :goto_13

    :cond_14
    :goto_10
    if-nez v22, :cond_16

    if-eqz v19, :cond_15

    if-nez v21, :cond_15

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object v9, v5

    move-object v7, v6

    move-wide/from16 v5, v23

    :try_start_10
    invoke-direct/range {v1 .. v6}, Lcom/bytedance/crash/java/a;->a(Ljava/lang/Thread;Ljava/lang/Throwable;ZJ)V

    goto :goto_11

    :cond_15
    move-object v9, v5

    move-object v7, v6

    :goto_11
    invoke-direct/range {p0 .. p0}, Lcom/bytedance/crash/java/a;->c()V

    :goto_12
    invoke-direct/range {p0 .. p0}, Lcom/bytedance/crash/java/a;->b()V

    invoke-direct/range {p0 .. p2}, Lcom/bytedance/crash/java/a;->c(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_e

    goto/16 :goto_18

    :cond_16
    move-object v9, v5

    move-object v7, v6

    monitor-enter p0

    :try_start_11
    iget v0, v8, Lcom/bytedance/crash/java/a;->g:I

    sub-int/2addr v0, v1

    iput v0, v8, Lcom/bytedance/crash/java/a;->g:I

    iget v0, v8, Lcom/bytedance/crash/java/a;->f:I

    sub-int/2addr v0, v1

    iput v0, v8, Lcom/bytedance/crash/java/a;->f:I

    monitor-exit p0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    invoke-static {v9, v7}, Lcom/bytedance/crash/java/a;->b(Ljava/lang/Throwable;Ljava/lang/Thread;)Ljava/lang/Throwable;

    move-result-object v0

    return-object v0

    :catchall_8
    move-exception v0

    :try_start_12
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    throw v0

    :catchall_9
    move-exception v0

    move v4, v11

    move-object/from16 v20, v12

    move-object v9, v14

    move-object v7, v15

    :goto_13
    move/from16 v5, v22

    goto :goto_17

    :catchall_a
    move-exception v0

    move-wide/from16 v23, v5

    move v4, v11

    move-object/from16 v20, v12

    move-object v9, v14

    move-object v7, v15

    const/4 v1, 0x1

    move/from16 v5, v22

    goto :goto_16

    :catchall_b
    move-exception v0

    move-wide/from16 v23, v5

    goto :goto_14

    :catchall_c
    move-exception v0

    move v4, v11

    move-object/from16 v20, v12

    move-object v9, v14

    move-object v7, v15

    move-wide/from16 v23, v22

    goto :goto_15

    :catchall_d
    move-exception v0

    move-wide/from16 v23, v6

    :goto_14
    move v4, v11

    move-object/from16 v20, v12

    move-object v9, v14

    move-object v7, v15

    :goto_15
    const/4 v1, 0x1

    const/4 v5, 0x0

    :goto_16
    const/16 v21, 0x0

    :goto_17
    :try_start_13
    invoke-static {v0}, Lcom/bytedance/crash/util/ae;->isOutOfMemoryError(Ljava/lang/Throwable;)Z

    move-result v2

    if-nez v2, :cond_17

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_10

    :cond_17
    if-nez v5, :cond_19

    if-eqz v19, :cond_18

    if-nez v21, :cond_18

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-wide/from16 v5, v23

    :try_start_14
    invoke-direct/range {v1 .. v6}, Lcom/bytedance/crash/java/a;->a(Ljava/lang/Thread;Ljava/lang/Throwable;ZJ)V

    :cond_18
    invoke-direct/range {p0 .. p0}, Lcom/bytedance/crash/java/a;->c()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_e

    goto :goto_12

    :catchall_e
    :goto_18
    return-object v20

    :cond_19
    monitor-enter p0

    :try_start_15
    iget v0, v8, Lcom/bytedance/crash/java/a;->g:I

    sub-int/2addr v0, v1

    iput v0, v8, Lcom/bytedance/crash/java/a;->g:I

    iget v0, v8, Lcom/bytedance/crash/java/a;->f:I

    sub-int/2addr v0, v1

    iput v0, v8, Lcom/bytedance/crash/java/a;->f:I

    monitor-exit p0
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_f

    invoke-static {v9, v7}, Lcom/bytedance/crash/java/a;->b(Ljava/lang/Throwable;Ljava/lang/Thread;)Ljava/lang/Throwable;

    move-result-object v0

    return-object v0

    :catchall_f
    move-exception v0

    :try_start_16
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_f

    throw v0

    :catchall_10
    move-exception v0

    if-nez v5, :cond_1b

    if-eqz v19, :cond_1a

    if-nez v21, :cond_1a

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-wide/from16 v5, v23

    :try_start_17
    invoke-direct/range {v1 .. v6}, Lcom/bytedance/crash/java/a;->a(Ljava/lang/Thread;Ljava/lang/Throwable;ZJ)V

    :cond_1a
    invoke-direct/range {p0 .. p0}, Lcom/bytedance/crash/java/a;->c()V

    invoke-direct/range {p0 .. p0}, Lcom/bytedance/crash/java/a;->b()V

    invoke-direct/range {p0 .. p2}, Lcom/bytedance/crash/java/a;->c(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_11

    :catchall_11
    throw v0

    :cond_1b
    monitor-enter p0

    :try_start_18
    iget v0, v8, Lcom/bytedance/crash/java/a;->g:I

    sub-int/2addr v0, v1

    iput v0, v8, Lcom/bytedance/crash/java/a;->g:I

    iget v0, v8, Lcom/bytedance/crash/java/a;->f:I

    sub-int/2addr v0, v1

    iput v0, v8, Lcom/bytedance/crash/java/a;->f:I

    monitor-exit p0
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_12

    invoke-static {v9, v7}, Lcom/bytedance/crash/java/a;->b(Ljava/lang/Throwable;Ljava/lang/Thread;)Ljava/lang/Throwable;

    move-result-object v0

    return-object v0

    :catchall_12
    move-exception v0

    :try_start_19
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_12

    goto :goto_1a

    :goto_19
    throw v0

    :goto_1a
    goto :goto_19
.end method

.method private a()V
    .locals 1

    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    if-eq v0, p0, :cond_0

    iput-object v0, p0, Lcom/bytedance/crash/java/a;->c:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    :cond_0
    return-void
.end method

.method private a(Ljava/lang/Thread;Ljava/lang/Throwable;ZJ)V
    .locals 7

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/c;->getOOMCallbackMap()Ljava/util/List;

    move-result-object v6

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-static/range {v1 .. v6}, Lcom/bytedance/crash/java/a;->a(Ljava/lang/Thread;Ljava/lang/Throwable;ZJLjava/util/List;)V

    return-void
.end method

.method private static a(Ljava/lang/Thread;Ljava/lang/Throwable;ZJLjava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Thread;",
            "Ljava/lang/Throwable;",
            "ZJ",
            "Ljava/util/List<",
            "Lcom/bytedance/crash/IOOMCallback;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    sget-object p2, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    :goto_0
    invoke-interface {p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :goto_1
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/crash/IOOMCallback;

    move-object v1, p2

    move-object v2, p1

    move-object v3, p0

    move-wide v4, p3

    :try_start_0
    invoke-interface/range {v0 .. v5}, Lcom/bytedance/crash/IOOMCallback;->onCrash(Lcom/bytedance/crash/CrashType;Ljava/lang/Throwable;Ljava/lang/Thread;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method private static b(Ljava/lang/Throwable;Ljava/lang/Thread;)Ljava/lang/Throwable;
    .locals 3

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/bytedance/crash/java/a;->n:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    :try_start_0
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/java/b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v1, p0, p1}, Lcom/bytedance/crash/java/b;->afterIgnore(Ljava/lang/Throwable;Ljava/lang/Thread;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    return-object p0

    :catchall_1
    nop

    :cond_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    if-ne p0, p1, :cond_1

    :try_start_2
    invoke-static {}, Landroid/os/Looper;->loop()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    return-object p0

    :cond_1
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private b()V
    .locals 7

    monitor-enter p0

    :try_start_0
    iget v0, p0, Lcom/bytedance/crash/java/a;->g:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/bytedance/crash/java/a;->g:I

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    :goto_0
    iget v2, p0, Lcom/bytedance/crash/java/a;->g:I

    if-eqz v2, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/16 v4, 0x2710

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    const-wide/16 v2, 0x32

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method private b(Ljava/lang/Thread;Ljava/lang/Throwable;)Z
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getCallCenter()Lcom/bytedance/crash/AppDataCenter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/AppDataCenter;->getCrashFilter()Lcom/bytedance/crash/ICrashFilter;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    :try_start_0
    invoke-interface {v0, p2, p1}, Lcom/bytedance/crash/ICrashFilter;->onJavaCrashFilter(Ljava/lang/Throwable;Ljava/lang/Thread;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    nop

    :catchall_0
    :cond_1
    :goto_0
    return v1
.end method

.method private c()V
    .locals 7

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getJavaCrashLogPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {}, Lcom/bytedance/crash/util/u;->getNativeCrashDirectory()Ljava/io/File;

    move-result-object v1

    invoke-static {v0}, Lcom/bytedance/crash/util/m;->isEmpty(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v1}, Lcom/bytedance/crash/util/m;->isEmpty(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    :goto_0
    invoke-static {}, Lcom/bytedance/crash/upload/l;->endLaunchScan()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/16 v4, 0x2710

    cmp-long v6, v2, v4

    if-gez v6, :cond_1

    const-wide/16 v2, 0x1f4

    :try_start_0
    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    goto :goto_0

    :cond_1
    return-void
.end method

.method private c(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/java/a;->c:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_1

    if-eq v0, p0, :cond_1

    const/16 v0, 0x200

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->shouldReturn(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/bytedance/crash/java/a;->c:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method

.method private d()Z
    .locals 2

    const-string v0, "exception_modules"

    const-string v1, "oom_callback"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/b;->getSampleResult([Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static getInstance()Lcom/bytedance/crash/java/a;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/java/a;->b:Lcom/bytedance/crash/java/a;

    if-nez v0, :cond_0

    new-instance v0, Lcom/bytedance/crash/java/a;

    invoke-direct {v0}, Lcom/bytedance/crash/java/a;-><init>()V

    sput-object v0, Lcom/bytedance/crash/java/a;->b:Lcom/bytedance/crash/java/a;

    :cond_0
    sget-object v0, Lcom/bytedance/crash/java/a;->b:Lcom/bytedance/crash/java/a;

    return-object v0
.end method

.method public static hasCrash()Z
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/java/a;->j:Z

    return v0
.end method

.method public static hasCrashBefore()Z
    .locals 1

    sget-object v0, Lcom/bytedance/crash/java/a;->k:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static hprofCallback(Ljava/lang/Thread;Ljava/lang/Throwable;ZJ)V
    .locals 7

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/c;->getHprofCallbackMap()Ljava/util/List;

    move-result-object v6

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-wide v4, p3

    invoke-static/range {v1 .. v6}, Lcom/bytedance/crash/java/a;->a(Ljava/lang/Thread;Ljava/lang/Throwable;ZJLjava/util/List;)V

    return-void
.end method

.method public static isLaunchCrash(J)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/java/f;->isLaunchCrash(J)Z

    move-result p0

    return p0
.end method

.method public static reportError(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/java/a$3;

    invoke-direct {v1, p0}, Lcom/bytedance/crash/java/a$3;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static reportError(Ljava/lang/Throwable;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/java/a$2;

    invoke-direct {v1, p0}, Lcom/bytedance/crash/java/a$2;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static setIgnoreHandler(Lcom/bytedance/crash/java/b;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/java/a;->n:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public addCrashUUID(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/bytedance/crash/java/a;->h:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public d(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 11

    const-string v0, "[uncaughtExceptionCustom] mLaunchCrashDisposer "

    iget v1, p0, Lcom/bytedance/crash/java/a;->f:I

    if-lez v1, :cond_0

    const-string p1, "uncaughtExceptionCustom: inner crash is pending, return"

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v8, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p2}, Lcom/bytedance/crash/util/ae;->isOutOfMemoryError(Ljava/lang/Throwable;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v4, 0x0

    :goto_0
    :try_start_1
    sget-object v5, Lcom/bytedance/crash/CrashType;->CJAVA:Lcom/bytedance/crash/CrashType;

    invoke-static {v2, v3, v5, v4, v1}, Lcom/bytedance/crash/NpthBus;->getUUID(JLcom/bytedance/crash/CrashType;ZZ)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/bytedance/crash/java/a;->addCrashUUID(Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/crash/util/u;->getJavaCrashLogPath(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    invoke-direct {v1, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v7, Ljava/io/File;

    const-string v4, "logEventStack"

    invoke-direct {v7, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/crash/java/a;->e:Lcom/bytedance/crash/java/c;

    if-eqz v1, :cond_1

    invoke-interface {v1, p2}, Lcom/bytedance/crash/java/c;->needDisposeException(Ljava/lang/Throwable;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/bytedance/crash/java/a;->e:Lcom/bytedance/crash/java/c;

    const/4 v9, 0x0

    const/4 v10, 0x1

    move-object v4, p1

    move-object v5, p2

    invoke-interface/range {v1 .. v10}, Lcom/bytedance/crash/java/c;->a(JLjava/lang/Thread;Ljava/lang/Throwable;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;ZZ)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_1
    return-void
.end method

.method public exceptionCallback(Ljava/lang/Thread;Ljava/lang/Throwable;ZLcom/bytedance/crash/entity/b;)V
    .locals 7

    if-eqz p3, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object p3

    invoke-virtual {p3}, Lcom/bytedance/crash/runtime/c;->getLaunchCrashCallbackMap()Ljava/util/List;

    move-result-object p3

    sget-object v0, Lcom/bytedance/crash/CrashType;->LAUNCH:Lcom/bytedance/crash/CrashType;

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthCore;->getCallCenter()Lcom/bytedance/crash/runtime/c;

    move-result-object p3

    invoke-virtual {p3}, Lcom/bytedance/crash/runtime/c;->getJavaCrashCallbackMap()Ljava/util/List;

    move-result-object p3

    sget-object v0, Lcom/bytedance/crash/CrashType;->JAVA:Lcom/bytedance/crash/CrashType;

    :goto_0
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/crash/ICrashCallback;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    :try_start_0
    invoke-static {p2}, Lcom/bytedance/crash/util/ae;->getExceptionStack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v0, v4, p1}, Lcom/bytedance/crash/ICrashCallback;->onCrash(Lcom/bytedance/crash/CrashType;Ljava/lang/String;Ljava/lang/Thread;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "callback_cost_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v2

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p4, v4, v5}, Lcom/bytedance/crash/entity/b;->addCustom(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v4

    invoke-static {v4}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/Throwable;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "callback_err_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p4, v1, v2}, Lcom/bytedance/crash/entity/b;->addCustom(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/crash/entity/b;

    goto :goto_1

    :cond_1
    return-void
.end method

.method public isCurrentCrash(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/bytedance/crash/java/a;->h:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public setJavaCrashDisposer(Lcom/bytedance/crash/java/c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/java/a;->e:Lcom/bytedance/crash/java/c;

    return-void
.end method

.method public setLaunchCrashDisposer(Lcom/bytedance/crash/java/c;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/java/a;->d:Lcom/bytedance/crash/java/c;

    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 0

    :goto_0
    invoke-direct {p0, p1, p2}, Lcom/bytedance/crash/java/a;->a(Ljava/lang/Thread;Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    return-void
.end method
