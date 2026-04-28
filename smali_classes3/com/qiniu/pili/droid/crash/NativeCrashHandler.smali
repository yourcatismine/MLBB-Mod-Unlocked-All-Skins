.class public Lcom/qiniu/pili/droid/crash/NativeCrashHandler;
.super Ljava/lang/Object;
.source "NativeCrashHandler.java"


# static fields
.field private static c:Lcom/qiniu/pili/droid/crash/NativeCrashHandler;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;

    invoke-direct {v0}, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;-><init>()V

    sput-object v0, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->c:Lcom/qiniu/pili/droid/crash/NativeCrashHandler;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->b:Z

    return-void
.end method

.method private static a(ZLjava/lang/String;)Ljava/lang/String;
    .locals 5

    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->getAllStackTraces()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Thread;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_1

    const-string v3, "main"

    :try_start_1
    invoke-virtual {v2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    :cond_1
    if-nez p0, :cond_0

    invoke-virtual {v2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/StackTraceElement;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v2, p1, v1

    const-string v3, "    at "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p0

    :catch_0
    :cond_4
    const/4 p0, 0x0

    return-object p0
.end method

.method public static b()Lcom/qiniu/pili/droid/crash/NativeCrashHandler;
    .locals 1

    sget-object v0, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->c:Lcom/qiniu/pili/droid/crash/NativeCrashHandler;

    return-object v0
.end method

.method private static crashCallback(Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;)V
    .locals 1

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    :try_start_0
    invoke-static {p0}, Lcom/qiniu/pili/droid/crash/j;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    throw p1

    :catch_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :goto_0
    if-eqz p2, :cond_0

    invoke-static {p3, p4}, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->a(ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_0
    const/4 p0, 0x0

    :goto_1
    new-instance p2, Lcom/qiniu/pili/droid/crash/i;

    invoke-static {}, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->b()Lcom/qiniu/pili/droid/crash/NativeCrashHandler;

    move-result-object p3

    iget-object p3, p3, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->a:Landroid/content/Context;

    invoke-direct {p2, p3}, Lcom/qiniu/pili/droid/crash/i;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p1}, Lcom/qiniu/pili/droid/crash/i;->a(Ljava/util/Map;)Lcom/qiniu/pili/droid/crash/i;

    if-eqz p0, :cond_1

    const-string p1, "java stacktrace"

    invoke-virtual {p2, p1, p0}, Lcom/qiniu/pili/droid/crash/i;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/qiniu/pili/droid/crash/i;

    :cond_1
    invoke-virtual {p2}, Lcom/qiniu/pili/droid/crash/i;->a()V

    return-void
.end method

.method private static native nativeInit(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZIIIZZZZI[Ljava/lang/String;ZZIIIZ)I
.end method

.method private static native nativeNotifyJavaCrashed()V
.end method

.method private static native nativeTestCrash(I)V
.end method

.method private static traceCallback(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->b()Lcom/qiniu/pili/droid/crash/NativeCrashHandler;

    move-result-object p1

    iget-object p1, p1, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/qiniu/pili/droid/crash/k;->a(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-static {}, Lcom/qiniu/pili/droid/crash/f;->f()Lcom/qiniu/pili/droid/crash/f;

    move-result-object p1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/qiniu/pili/droid/crash/f;->a(Ljava/io/File;)Z

    return-void

    :cond_1
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    :try_start_0
    invoke-static {p0}, Lcom/qiniu/pili/droid/crash/j;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_0

    :catchall_0
    move-exception p1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    throw p1

    :catch_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :goto_0
    new-instance p0, Lcom/qiniu/pili/droid/crash/i;

    invoke-static {}, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->b()Lcom/qiniu/pili/droid/crash/NativeCrashHandler;

    move-result-object v0

    iget-object v0, v0, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->a:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/qiniu/pili/droid/crash/i;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, p1}, Lcom/qiniu/pili/droid/crash/i;->a(Ljava/util/Map;)Lcom/qiniu/pili/droid/crash/i;

    move-result-object p0

    invoke-virtual {p0}, Lcom/qiniu/pili/droid/crash/i;->a()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-boolean v0, p0, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->b:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->nativeNotifyJavaCrashed()V

    :cond_0
    return-void
.end method

.method public a(Landroid/content/Context;)V
    .locals 30

    move-object/from16 v0, p0

    :try_start_0
    const-string v1, "pldroid_crash"

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->a:Landroid/content/Context;

    :try_start_1
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-static {}, Lcom/qiniu/pili/droid/crash/k;->a()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v6, Landroid/os/Build;->BRAND:Ljava/lang/String;

    sget-object v7, Landroid/os/Build;->MODEL:Ljava/lang/String;

    sget-object v8, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-static/range {p1 .. p1}, Lcom/qiniu/pili/droid/crash/k;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v11, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-static {}, Lcom/qiniu/pili/droid/crash/f;->f()Lcom/qiniu/pili/droid/crash/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/qiniu/pili/droid/crash/f;->d()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x1

    const/4 v14, 0x1

    const/16 v15, 0x32

    const/16 v16, 0x32

    const/16 v17, 0xc8

    const/16 v18, 0x1

    const/16 v19, 0x1

    const/16 v20, 0x1

    const/16 v21, 0x1

    const/16 v22, 0x5

    sget-object v29, Lcom/qiniu/pili/droid/crash/b;->a:[Ljava/lang/String;

    const/16 v23, 0x1

    const/16 v24, 0x1

    const/16 v25, 0x32

    const/16 v26, 0x32

    const/16 v27, 0xc8

    const/16 v28, 0x1

    move v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move-object v10, v11

    move-object v11, v12

    move v12, v13

    move v13, v14

    move v14, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v19

    move/from16 v19, v20

    move/from16 v20, v21

    move/from16 v21, v22

    move-object/from16 v22, v29

    invoke-static/range {v1 .. v28}, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->nativeInit(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZIIIZZZZI[Ljava/lang/String;ZZIIIZ)I

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/qiniu/pili/droid/crash/NativeCrashHandler;->b:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return-void
.end method
