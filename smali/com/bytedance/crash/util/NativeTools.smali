.class public Lcom/bytedance/crash/util/NativeTools;
.super Ljava/lang/Object;
.source "NativeTools.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/crash/util/NativeTools$NativeHeapSize;
    }
.end annotation


# static fields
.field private static a:Lcom/bytedance/crash/util/NativeTools; = null

.field private static final b:I = 0x0

.field private static final c:I = 0x1

.field private static final d:I = 0x2

.field private static final e:I = 0x3

.field private static final f:I = 0x4

.field private static final g:I = 0x5

.field private static final h:I = 0x0

.field private static final i:I = 0x1

.field private static k:Ljava/util/HashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static l:Ljava/util/concurrent/ConcurrentHashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final m:I = 0xa


# instance fields
.field private volatile j:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/bytedance/crash/util/NativeTools;->l:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/bytedance/crash/util/NativeTools;->k:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    const-string v0, "npth_tools"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-boolean v1, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    :try_start_0
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    iput-boolean v1, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :try_start_1
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/bytedance/librarian/b;->loadLibraryForModule(Ljava/lang/String;Landroid/content/Context;)V

    iput-boolean v1, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    nop

    :goto_0
    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/bytedance/crash/util/NativeTools$1;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/util/NativeTools$1;-><init>(Lcom/bytedance/crash/util/NativeTools;)V

    invoke-static {v0}, Lcom/bytedance/crash/util/v;->setLogcatImpl(Lcom/bytedance/crash/util/v$a;)V

    :cond_0
    return-void
.end method

.method public static a()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/crash/util/NativeTools;->l:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public static a(Ljava/io/File;)V
    .locals 6

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->a()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/bytedance/crash/util/m;->writeFile(Ljava/io/File;Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/util/NativeTools;->l:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/bytedance/crash/NpthCore;->isInit()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->c()V

    :cond_0
    return-void
.end method

.method public static b()V
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->d(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    if-eqz v0, :cond_0

    array-length v1, v0

    const/16 v2, 0xa

    if-le v1, v2, :cond_0

    const/4 v1, 0x0

    :goto_0
    array-length v3, v0

    sub-int/2addr v3, v2

    if-ge v1, v3, :cond_0

    aget-object v3, v0, v1

    invoke-static {v3}, Lcom/bytedance/crash/util/m;->deleteFile(Ljava/io/File;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v0

    new-instance v2, Ljava/io/File;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/crash/util/u;->d(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "_native_uuid.txt"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/bytedance/crash/util/NativeTools;->a(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method

.method private static c()V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/util/NativeTools$2;

    invoke-direct {v1}, Lcom/bytedance/crash/util/NativeTools$2;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static compatibleBuildID(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p0, :cond_0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x10

    if-ge v1, v2, :cond_1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    :cond_1
    const/4 v1, 0x6

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0xb

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x9

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0xe

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0xf

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0xd

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x20

    if-lt v1, v3, :cond_2

    invoke-virtual {v0, p0, v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    const/16 p0, 0x30

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static native doCommonLogPath(ILjava/lang/String;)I
.end method

.method private static native doDumpEnvInfo()J
.end method

.method private static native doEnvMonitorInit(I)V
.end method

.method private static native doSetNpthCatchAddr(J)V
.end method

.method public static get()Lcom/bytedance/crash/util/NativeTools;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/util/NativeTools;->a:Lcom/bytedance/crash/util/NativeTools;

    if-nez v0, :cond_1

    const-class v0, Lcom/bytedance/crash/util/NativeTools;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/crash/util/NativeTools;->a:Lcom/bytedance/crash/util/NativeTools;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/crash/util/NativeTools;

    invoke-direct {v1}, Lcom/bytedance/crash/util/NativeTools;-><init>()V

    sput-object v1, Lcom/bytedance/crash/util/NativeTools;->a:Lcom/bytedance/crash/util/NativeTools;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-boolean v1, v1, Lcom/bytedance/crash/util/NativeTools;->j:Z

    if-eqz v1, :cond_0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/nativecrash/NativeImpl;->checkNativeLibDir(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/bytedance/crash/util/NativeTools;->nativeToolsInit(ILjava/lang/String;)I

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->getNpthCatchAddr()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/bytedance/crash/util/NativeTools;->doSetNpthCatchAddr(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_0
    :try_start_2
    monitor-exit v0

    goto :goto_0

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/crash/util/NativeTools;->a:Lcom/bytedance/crash/util/NativeTools;

    return-object v0
.end method

.method public static getCommonLogPath()Ljava/lang/String;
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/u;->getExternalFileDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x2f

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static native nativeAnrDump(Ljava/lang/String;)I
.end method

.method private static native nativeAnrMonitorInit()I
.end method

.method private static native nativeAnrMonitorLoop()I
.end method

.method private static native nativeCloseFile(I)I
.end method

.method private static native nativeDumpCrashInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)I
.end method

.method private static native nativeDumpLogcat(Ljava/lang/String;Ljava/lang/String;)I
.end method

.method private static native nativeDumpPthreadList(Ljava/lang/String;Ljava/lang/String;)I
.end method

.method private static native nativeDumpThrowable(Ljava/lang/String;Ljava/lang/Throwable;)I
.end method

.method private static native nativeFillNativeHeapSize(Lcom/bytedance/crash/util/NativeTools$NativeHeapSize;)I
.end method

.method private static native nativeGetBuildID(Ljava/lang/String;)Ljava/lang/String;
.end method

.method private static native nativeGetFDCount()I
.end method

.method private static native nativeGetFdListForAPM()[Ljava/lang/String;
.end method

.method private static native nativeGetMapsSize(Ljava/lang/String;)I
.end method

.method private static native nativeGetOOMReason(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method private static native nativeGetPathSize(Ljava/lang/String;I)J
.end method

.method private static native nativeGetResendSigquit()I
.end method

.method private static native nativeGetSymbolAddress(Ljava/lang/String;Ljava/lang/String;I)J
.end method

.method private static native nativeGetThreadCpuTimeMills(I)J
.end method

.method private static native nativeGetThreadInfoFromTombStone(Ljava/lang/String;Ljava/lang/String;)I
.end method

.method private static native nativeIs64BitLibrary()Z
.end method

.method private static native nativeLockFile(Ljava/lang/String;)I
.end method

.method private static native nativeOpenFile(Ljava/lang/String;)I
.end method

.method private static native nativePidExists(I)Z
.end method

.method private static native nativeSetAppLibDir(Ljava/lang/String;)V
.end method

.method private static native nativeSetFdLimit()V
.end method

.method private static native nativeSetMallocInfoFunctionAddress(J)V
.end method

.method private static native nativeSetResendSigquit(I)V
.end method

.method private static native nativeTerminateMonitorWait(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZ)I
.end method

.method private static native nativeToolsInit(ILjava/lang/String;)I
.end method

.method private static native nativeUnlockFile(I)I
.end method

.method private static native nativeUpdateEspInfoFromTombStone(Ljava/lang/String;Ljava/lang/String;)I
.end method

.method private static native nativeWriteFile(ILjava/lang/String;I)I
.end method

.method private static onClearExcept([I)V
    .locals 0

    return-void
.end method

.method private static onFindOneDied(ILjava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/nativecrash/i;->a(ILjava/lang/String;)V

    return-void
.end method

.method private static onProcessBeWorker()V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "current be worker "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TermianteMonitor"

    invoke-static {v1, v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/util/NativeTools$3;

    invoke-direct {v1}, Lcom/bytedance/crash/util/NativeTools$3;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bytedance/crash/runtime/s;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static onStartAllClear()V
    .locals 0

    invoke-static {}, Lcom/bytedance/crash/nativecrash/i;->g()V

    return-void
.end method

.method private static reportEventForAnrMonitor()V
    .locals 6

    const-string v0, "NPTH_CATCH"

    invoke-static {}, Lcom/bytedance/crash/anr/e;->shouldEnableNewAnr()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/anr/k;->doSignalDumpTrace()V

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/anr/l;->getInstance(Landroid/content/Context;)Lcom/bytedance/crash/anr/l;

    move-result-object v1

    :try_start_0
    invoke-virtual {v1}, Lcom/bytedance/crash/anr/l;->getAnrManager()Lcom/bytedance/crash/anr/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/crash/anr/c;->doSignalTrace()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    invoke-static {}, Lcom/bytedance/apm/block/j;->notifySigQuit()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->supportAnrDump()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/bytedance/crash/util/u;->getTraceFile()Ljava/io/File;

    move-result-object v1

    const-string v2, "anr_signal_trace"

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/bytedance/crash/runtime/p;->addEvent(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/bytedance/crash/util/NativeTools;->nativeAnrDump(Ljava/lang/String;)I

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    const-string v2, "after_signal_trace"

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/bytedance/crash/runtime/p;->addEvent(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    invoke-static {}, Lcom/bytedance/apm/block/j;->notifySigQuitEnd()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_4
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v3

    invoke-virtual {v3, v0, v2}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :goto_1
    :try_start_5
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/crash/util/m;->readFileArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catchall_2
    :try_start_6
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    goto :goto_2

    :cond_1
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    const-wide/16 v4, -0x1

    :goto_2
    :try_start_7
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/crash/anr/l;->getInstance(Landroid/content/Context;)Lcom/bytedance/crash/anr/l;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/crash/anr/l;->getAnrManager()Lcom/bytedance/crash/anr/c;

    move-result-object v2

    invoke-virtual {v2, v1, v4, v5}, Lcom/bytedance/crash/anr/c;->startCheck(Lorg/json/JSONArray;J)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v1

    :try_start_8
    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :goto_3
    return-void
.end method

.method public static setAppLibDir(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/util/NativeTools;->a:Lcom/bytedance/crash/util/NativeTools;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, v0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    if-nez v0, :cond_1

    return-void

    :cond_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Lcom/bytedance/crash/util/NativeTools;->nativeSetAppLibDir(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public static supportAnrDump()Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/entity/Header;->isX86Device()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public CheckCompatibility()V
    .locals 0

    return-void
.end method

.method public EnvMonitor(ZI)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/android/bytehook/ByteHook;->init()I

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    if-eqz p1, :cond_2

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->getCommonLogPath()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/crash/util/NativeTools;->setCommonLogPath(ILjava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->getCommonLogPath()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/crash/util/NativeTools;->setCommonLogPath(ILjava/lang/String;)V

    :goto_0
    invoke-static {p2}, Lcom/bytedance/crash/util/NativeTools;->doEnvMonitorInit(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public anrDump(Ljava/lang/String;)Z
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/bytedance/crash/util/NativeTools;->nativeAnrDump(Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    return p1

    :catchall_0
    return v1
.end method

.method public closeFile(I)I
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/bytedance/crash/util/NativeTools;->nativeCloseFile(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    return v1
.end method

.method public dumpAllCrashInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    invoke-static/range {v0 .. v7}, Lcom/bytedance/crash/util/NativeTools;->nativeDumpCrashInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)I

    return-void
.end method

.method public dumpAllThread(Ljava/lang/String;Z)I
    .locals 10

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v5, p1

    move v9, p2

    :try_start_0
    invoke-static/range {v2 .. v9}, Lcom/bytedance/crash/util/NativeTools;->nativeDumpCrashInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    return v1
.end method

.method public dumpHprof(Ljava/lang/String;)I
    .locals 10

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v7, p1

    :try_start_0
    invoke-static/range {v2 .. v9}, Lcom/bytedance/crash/util/NativeTools;->nativeDumpCrashInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    return v1
.end method

.method public dumpLogcat(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {p1, p2}, Lcom/bytedance/crash/util/NativeTools;->nativeDumpLogcat(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    return v1
.end method

.method public dumpMallocInfo(Ljava/lang/String;)I
    .locals 10

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v8, p1

    :try_start_0
    invoke-static/range {v2 .. v9}, Lcom/bytedance/crash/util/NativeTools;->nativeDumpCrashInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    return v1
.end method

.method public dumpMaps(Ljava/lang/String;Z)I
    .locals 10

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, p1

    move v9, p2

    :try_start_0
    invoke-static/range {v2 .. v9}, Lcom/bytedance/crash/util/NativeTools;->nativeDumpCrashInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    return v1
.end method

.method public dumpPthreadList(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {p1, p2}, Lcom/bytedance/crash/util/NativeTools;->nativeDumpPthreadList(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public enterAnrMonitorLooper()I
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->nativeAnrMonitorLoop()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    return v1
.end method

.method public fillNativeHeapSize()V
    .locals 1

    new-instance v0, Lcom/bytedance/crash/util/NativeTools$NativeHeapSize;

    invoke-direct {v0, p0}, Lcom/bytedance/crash/util/NativeTools$NativeHeapSize;-><init>(Lcom/bytedance/crash/util/NativeTools;)V

    invoke-static {v0}, Lcom/bytedance/crash/util/NativeTools;->nativeFillNativeHeapSize(Lcom/bytedance/crash/util/NativeTools$NativeHeapSize;)I

    invoke-virtual {v0}, Lcom/bytedance/crash/util/NativeTools$NativeHeapSize;->print()V

    return-void
.end method

.method public getBuildID(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    :try_start_0
    invoke-static {p1}, Lcom/bytedance/crash/util/NativeTools;->nativeGetBuildID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Lcom/bytedance/crash/util/NativeTools;->l:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v0, Lcom/bytedance/crash/util/NativeTools;->l:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :cond_1
    return-object v0

    :catchall_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getDumpEnvInfoAddr()J
    .locals 3

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const-wide/16 v1, 0x0

    if-nez v0, :cond_0

    return-wide v1

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->doDumpEnvInfo()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    return-wide v1
.end method

.method public getFDCount()I
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->nativeGetFDCount()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    return v1
.end method

.method public getFdListForAPM()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->nativeGetFdListForAPM()[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v0

    :catchall_0
    return-object v1
.end method

.method public getFileSize(Ljava/lang/String;)J
    .locals 2

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/bytedance/crash/util/NativeTools;->nativeGetPathSize(Ljava/lang/String;I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getFolderSize(Ljava/lang/String;)J
    .locals 2

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/bytedance/crash/util/NativeTools;->nativeGetPathSize(Ljava/lang/String;I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getMapSize(Ljava/lang/String;)I
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/bytedance/crash/util/NativeTools;->nativeGetMapsSize(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    return v1
.end method

.method public getOOMReason(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const-string v1, "UNKNOWN"

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    invoke-static {p1, p2}, Lcom/bytedance/crash/util/NativeTools;->nativeGetOOMReason(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, p1

    :catchall_0
    :goto_0
    return-object v1
.end method

.method public getResendSigquit()Z
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->nativeGetResendSigquit()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :catchall_0
    :cond_1
    return v1
.end method

.method public getSoUUID(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 9

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const-string v2, "\n"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v2, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_2

    aget-object v5, p1, v4

    invoke-static {v5}, Lcom/bytedance/crash/nativecrash/j;->a(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v6

    const/4 v7, 0x1

    aget-object v7, v5, v7

    invoke-virtual {v6, v7}, Lcom/bytedance/crash/util/NativeTools;->getSoUUIDCurrent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    aget-object v7, v5, v3

    invoke-virtual {v1, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_1

    :cond_0
    aget-object v7, v5, v3

    invoke-virtual {v1, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "lib_name"

    aget-object v5, v5, v3

    invoke-static {v7, v8, v5}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "lib_uuid"

    invoke-static {v7, v5, v6}, Lcom/bytedance/crash/util/q;->jsonPutWithCatch(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public getSoUUIDCurrent(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/bytedance/crash/util/NativeTools;->k:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/crash/util/NativeTools;->getBuildID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/NativeTools;->compatibleBuildID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/bytedance/crash/util/NativeTools;->k:Ljava/util/HashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method public getSymbolAddress(Ljava/lang/String;Ljava/lang/String;Z)J
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    if-nez v0, :cond_0

    const-wide/16 p1, -0x1

    return-wide p1

    :cond_0
    if-eqz p3, :cond_1

    const/4 p3, 0x1

    goto :goto_0

    :cond_1
    const/4 p3, 0x0

    :goto_0
    :try_start_0
    invoke-static {p1, p2, p3}, Lcom/bytedance/crash/util/NativeTools;->nativeGetSymbolAddress(Ljava/lang/String;Ljava/lang/String;I)J

    move-result-wide p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide p1

    :catchall_0
    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public getThreadCpuTimeMills(I)J
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    if-nez v0, :cond_0

    const-wide/16 v0, -0x1

    return-wide v0

    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/bytedance/crash/util/NativeTools;->nativeGetThreadCpuTimeMills(I)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getThreadInfoFromTombStone(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {p1, p2}, Lcom/bytedance/crash/util/NativeTools;->nativeGetThreadInfoFromTombStone(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    return v1
.end method

.method public increaseFdLimit()V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->nativeSetFdLimit()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public initAnrMonitor()I
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->nativeAnrMonitorInit()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    return v1
.end method

.method public is64BitRuntime()Z
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->nativeIs64BitLibrary()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    return v1
.end method

.method public lockFile(Ljava/lang/String;)I
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/bytedance/crash/util/NativeTools;->nativeLockFile(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    return v1
.end method

.method public openFile(Ljava/lang/String;)I
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/bytedance/crash/util/NativeTools;->nativeOpenFile(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    return v1
.end method

.method public pidExists(I)Z
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/bytedance/crash/util/NativeTools;->nativePidExists(I)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    return v1
.end method

.method public setCommonLogPath(ILjava/lang/String;)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {p1, p2}, Lcom/bytedance/crash/util/NativeTools;->doCommonLogPath(ILjava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public setMallocInfoFunc(J)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {p1, p2}, Lcom/bytedance/crash/util/NativeTools;->nativeSetMallocInfoFunctionAddress(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public setResendSigquit(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    :try_start_0
    invoke-static {p1}, Lcom/bytedance/crash/util/NativeTools;->nativeSetResendSigquit(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public soLoadedSuccess()Z
    .locals 1

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    return v0
.end method

.method public terminateMonitorWait(JLjava/lang/String;Ljava/lang/String;)I
    .locals 10

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result v7

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/util/b;->isMainProcess(Landroid/content/Context;)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_2

    invoke-static {}, Lcom/bytedance/crash/runtime/b;->enableKillHistoryDataSub()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v8, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v8, 0x1

    :goto_1
    invoke-static {}, Lcom/bytedance/crash/runtime/b;->disableKillHistorySubProcess()Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v9, 0x1

    goto :goto_2

    :cond_3
    const/4 v9, 0x0

    :goto_2
    move-wide v2, p1

    move-object v4, p3

    move-object v5, p4

    invoke-static/range {v2 .. v9}, Lcom/bytedance/crash/util/NativeTools;->nativeTerminateMonitorWait(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZ)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    return v1
.end method

.method public unlockFile(I)I
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/bytedance/crash/util/NativeTools;->nativeUnlockFile(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    return v1
.end method

.method public updateEspInfoFromTombStone(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {p1, p2}, Lcom/bytedance/crash/util/NativeTools;->nativeUpdateEspInfoFromTombStone(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    return v1
.end method

.method public writeFile(ILjava/lang/String;)I
    .locals 2

    iget-boolean v0, p0, Lcom/bytedance/crash/util/NativeTools;->j:Z

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p1, p2, v0}, Lcom/bytedance/crash/util/NativeTools;->nativeWriteFile(ILjava/lang/String;I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    return v1
.end method
