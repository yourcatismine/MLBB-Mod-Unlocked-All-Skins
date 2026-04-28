.class public Lcom/bytedance/crash/runtime/j;
.super Ljava/lang/Object;
.source "LogcatDump.java"


# static fields
.field public static final LEVEL_DEBUG:I = 0x1

.field public static final LEVEL_ERROR:I = 0x4

.field public static final LEVEL_INFO:I = 0x2

.field public static final LEVEL_VERBOSE:I = 0x0

.field public static final LEVEL_WARING:I = 0x3

.field private static final a:I = 0x7d000

.field private static final b:I = 0xbb8

.field private static final c:I = 0x2

.field private static final d:I = 0x1

.field private static final e:I = 0x3

.field private static final f:Ljava/lang/String; = "single_logcat"

.field private static g:Lcom/bytedance/crash/runtime/i;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 6

    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x7d000

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    sub-long/2addr v1, v3

    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/util/m;->readFileArray(Ljava/io/File;J)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {p0}, Lcom/bytedance/crash/util/m;->readFileArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    invoke-static {p0}, Lcom/bytedance/crash/util/y;->e(Ljava/lang/Throwable;)V

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static dumpLogcat(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/util/NativeTools;->soLoadedSuccess()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "single_logcat"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/bytedance/crash/util/d;->check(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "use native single logcat"

    invoke-static {v0}, Lcom/bytedance/crash/util/y;->i(Ljava/lang/Object;)V

    invoke-static {}, Lcom/bytedance/crash/util/NativeTools;->get()Lcom/bytedance/crash/util/NativeTools;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/util/NativeTools;->dumpLogcat(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p2, :cond_0

    const-wide/16 p0, 0xbb8

    invoke-static {p0, p1}, Landroid/os/SystemClock;->sleep(J)V

    :cond_0
    return-void

    :cond_1
    const-string p1, "use java logcat cause native logcat error"

    invoke-static {p1}, Lcom/bytedance/crash/util/y;->w(Ljava/lang/String;)V

    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    new-instance p2, Lcom/bytedance/crash/runtime/j$1;

    invoke-direct {p2, p0, p1}, Lcom/bytedance/crash/runtime/j$1;-><init>(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    :try_start_0
    new-instance p0, Ljava/lang/Thread;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method public static getLogcatFromNative(Ljava/io/File;)Lorg/json/JSONArray;
    .locals 5

    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "logcat.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    const-string v2, "logerr.txt"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    const/4 v2, 0x1

    if-eqz p0, :cond_1

    invoke-static {v0}, Lcom/bytedance/crash/util/z;->crashFileExist(Ljava/io/File;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x2

    const-string v4, "single_logcat"

    if-eqz p0, :cond_0

    :try_start_1
    invoke-static {v4, v3, v2}, Lcom/bytedance/crash/util/d;->success(Ljava/lang/String;II)V

    goto :goto_0

    :cond_0
    const/4 p0, 0x3

    invoke-static {v4, v3, p0}, Lcom/bytedance/crash/util/d;->fail(Ljava/lang/String;II)V

    :cond_1
    :goto_0
    invoke-static {v0, v1, v2}, Lcom/bytedance/crash/util/i;->dumpLogcat(Ljava/io/File;Ljava/io/File;Z)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/runtime/j;->a(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v0

    const-string v1, "NPTH_CATCH"

    invoke-virtual {v0, v1, p0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getLogcatFromNative(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    sget-object v0, Lcom/bytedance/crash/runtime/j;->g:Lcom/bytedance/crash/runtime/i;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getNativeUUID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    sget-object v0, Lcom/bytedance/crash/runtime/j;->g:Lcom/bytedance/crash/runtime/i;

    invoke-interface {v0}, Lcom/bytedance/crash/runtime/i;->getLogcatContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/crash/runtime/j;->a(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception v0

    invoke-static {}, Lcom/bytedance/crash/Ensure;->getInstance()Lcom/bytedance/crash/EnsureImpl;

    move-result-object v1

    const-string v2, "NPTH_CATCH"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHereForce(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/NpthBus;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/bytedance/crash/util/u;->getExternalFilePath(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/crash/runtime/j;->getLogcatFromNative(Ljava/io/File;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static setLogcatImpl(Lcom/bytedance/crash/runtime/i;)V
    .locals 0

    sput-object p0, Lcom/bytedance/crash/runtime/j;->g:Lcom/bytedance/crash/runtime/i;

    return-void
.end method
