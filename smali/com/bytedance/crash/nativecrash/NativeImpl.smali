.class public Lcom/bytedance/crash/nativecrash/NativeImpl;
.super Ljava/lang/Object;
.source "NativeImpl.java"


# static fields
.field public static final NATIVE_CHECK_FACT:D = 1.4

.field private static volatile a:Z = false

.field private static volatile b:Z = false

.field private static c:J = 0x64L

.field private static final d:J = 0x36ee80L

.field private static e:Ljava/lang/String;

.field private static f:Z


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

.method private static native CoredumpNativeInit(I)V
.end method

.method static synthetic a()J
    .locals 2

    sget-wide v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->c:J

    return-wide v0
.end method

.method static synthetic a(J)J
    .locals 0

    sput-wide p0, Lcom/bytedance/crash/nativecrash/NativeImpl;->c:J

    return-wide p0
.end method

.method public static a(I)V
    .locals 0

    :try_start_0
    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/NativeImpl;->CoredumpNativeInit(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static a(Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    sput-object p0, Lcom/bytedance/crash/nativecrash/NativeImpl;->e:Ljava/lang/String;

    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doChangeNativeLibraryDir(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static a([Ljava/lang/String;)V
    .locals 0

    :try_start_0
    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doSetCoredumpConfig([Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static b(I)V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doSetDropDataState(I)V

    return-void
.end method

.method public static b(J)V
    .locals 0

    invoke-static {p0, p1}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doSetCbDelayTime(J)V

    return-void
.end method

.method public static c(J)V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {p0, p1}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doSetGameNativeCallback(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static checkNativeLibDir(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->e:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v2, "libnpth_dumper.so"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    sput-object p0, Lcom/bytedance/crash/nativecrash/NativeImpl;->e:Ljava/lang/String;

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/bytedance/crash/nativecrash/h;->getSoDir()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/bytedance/crash/nativecrash/NativeImpl;->e:Ljava/lang/String;

    const/4 p0, 0x1

    sput-boolean p0, Lcom/bytedance/crash/nativecrash/NativeImpl;->f:Z

    const-string p0, "npth_dumper"

    const-string v0, "3.1.6-rc.68-g.oversea"

    invoke-static {p0, v0}, Lcom/bytedance/crash/nativecrash/h;->checkAndUpdateSo(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "npth_wrapper"

    invoke-static {p0, v0}, Lcom/bytedance/crash/nativecrash/h;->checkAndUpdateSo(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    sget-object p0, Lcom/bytedance/crash/nativecrash/NativeImpl;->e:Ljava/lang/String;

    return-object p0
.end method

.method public static checkSoFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".so"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/bytedance/crash/NpthBus;->registerSdk(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->f:Z

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lcom/bytedance/crash/nativecrash/h;->checkAndUpdateSo(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static createCallbackThread()I
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    if-nez v0, :cond_0

    const/16 v0, -0x3e8

    return v0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doCreateCallbackThread()I

    move-result v0

    return v0
.end method

.method public static delayCheck()V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doDelayCheck()V

    return-void
.end method

.method private static native doChangeNativeLibraryDir(Ljava/lang/String;)V
.end method

.method private static native doCheckNativeCrash()Z
.end method

.method private static native doCreateCallbackThread()I
.end method

.method private static native doDelayCheck()V
.end method

.method private static native doGetCrashHeader(Ljava/lang/String;)Ljava/lang/String;
.end method

.method private static native doGetNpthCatchAddr()J
.end method

.method private static native doPthreadKeyMonitorInit(I)V
.end method

.method private static native doRebuildTombstone(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method private static native doSetAlogFlushAddr(J)V
.end method

.method private static native doSetCbDelayTime(J)V
.end method

.method private static native doSetCoredumpConfig([Ljava/lang/String;)V
.end method

.method private static native doSetDropDataState(I)V
.end method

.method private static native doSetDumpEnvInfoAddr(J)V
.end method

.method private static native doSetGameNativeCallback(J)V
.end method

.method private static native doSetMallocInfoFunctionAddress(J)V
.end method

.method private static native doSetNativeCallbackAddr(J)V
.end method

.method private static native doSetUploadEnd()V
.end method

.method private static native doStartNativeCrashMonitor(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)I
.end method

.method public static doStartReRegisterNative()V
    .locals 4

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/runtime/n;->getDefaultHandler()Lcom/bytedance/crash/runtime/s;

    move-result-object v0

    new-instance v1, Lcom/bytedance/crash/nativecrash/NativeImpl$1;

    invoke-direct {v1}, Lcom/bytedance/crash/nativecrash/NativeImpl$1;-><init>()V

    sget-wide v2, Lcom/bytedance/crash/nativecrash/NativeImpl;->c:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/crash/runtime/s;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static duringNativeCrash()Z
    .locals 2

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doCheckNativeCrash()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    return v1
.end method

.method public static getNativeCrashHeader(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doGetCrashHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getNpthCatchAddr()J
    .locals 2

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doGetNpthCatchAddr()J

    move-result-wide v0

    return-wide v0
.end method

.method private static handleNativeCrash(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/NativeCrashCollector;->onNativeCrash(Ljava/lang/String;)V

    return-void
.end method

.method public static loadLibrary()Z
    .locals 2

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->b:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    return v0

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->b:Z

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    if-nez v0, :cond_1

    const-string v0, "npth"

    invoke-static {v0}, Lcom/bytedance/crash/util/ad;->loadLib(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    if-eqz v0, :cond_1

    const-string v0, "npth_tools"

    invoke-static {v0}, Lcom/bytedance/crash/util/ad;->loadLib(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/util/NativeTools;->getDumpEnvInfoAddr()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doSetDumpEnvInfoAddr(J)V

    :cond_1
    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    return v0
.end method

.method public static pthreadKeyMonitorInit(I)V
    .locals 0

    :try_start_0
    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doPthreadKeyMonitorInit(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static rebuildTombstone(Ljava/io/File;)V
    .locals 2

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getNativeCrashHeaderFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getNativeCrashMapsFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getNativeCrashTombstoneFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, v1}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doRebuildTombstone(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setAlogFlushAddr(J)V
    .locals 0

    return-void
.end method

.method public static setAlogFlushV2Addr(J)V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {p0, p1}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doSetAlogFlushAddr(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static setAlogLogDirAddr(J)V
    .locals 0

    return-void
.end method

.method public static setAlogLogFilePathToNative()V
    .locals 0

    return-void
.end method

.method public static setMallocInfoFunc(J)V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {p0, p1}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doSetMallocInfoFunctionAddress(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static setNativeCallbackFuncAddr(J)V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {p0, p1}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doSetNativeCallbackAddr(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static setUploadEnd()V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/NativeImpl;->a:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doSetUploadEnd()V

    return-void
.end method

.method public static startMonitorNativeCrash(Landroid/content/Context;)Z
    .locals 11

    invoke-static {}, Lcom/bytedance/crash/nativecrash/NativeImpl;->loadLibrary()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/bytedance/crash/util/u;->getRootDirectory(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/bytedance/crash/constants/a;->NATIVE_ROOT:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v6

    :try_start_0
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {p0}, Lcom/bytedance/crash/nativecrash/NativeImpl;->checkNativeLibDir(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getUpdateVersionCode()J

    move-result-wide v7

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getAppStartTime()J

    move-result-wide v9

    invoke-static/range {v3 .. v10}, Lcom/bytedance/crash/nativecrash/NativeImpl;->doStartNativeCrashMonitor(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JJ)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_0
    return v1
.end method
